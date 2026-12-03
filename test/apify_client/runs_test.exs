defmodule ApifyClient.RunsTest do
  use ExUnit.Case, async: true

  import ApifyClient.Test.Stub, only: [json: 3, query: 1]

  alias ApifyClient.Runs
  alias ApifyClient.Schemas.Run
  alias ApifyClient.Test.Stub

  defp opts(extra \\ []),
    do: Stub.opts(__MODULE__, [poll_interval_ms: 0] ++ extra)

  # Answers with the given statuses in order, repeating the last one.
  defp stub_statuses(statuses) do
    test_pid = self()
    counter = :counters.new(1, [])

    Req.Test.stub(__MODULE__, fn conn ->
      :counters.add(counter, 1, 1)
      n = :counters.get(counter, 1)
      send(test_pid, {:wait_for_finish, query(conn)["waitForFinish"]})
      status = Enum.at(statuses, n - 1, List.last(statuses))
      json(conn, 200, %{"data" => %{"id" => "run-1", "status" => status}})
    end)

    counter
  end

  describe "wait_for_finish/2" do
    test "polls until a terminal status" do
      counter = stub_statuses(["RUNNING", "RUNNING", "SUCCEEDED"])

      assert {:ok, %Run{status: "SUCCEEDED"}} = Runs.wait_for_finish("run-1", opts())
      assert :counters.get(counter, 1) == 3
      assert_received {:wait_for_finish, "60"}
    end

    for status <- ~w(FAILED ABORTED TIMED-OUT) do
      test "stops at #{status}" do
        stub_statuses([unquote(status)])
        assert {:ok, %Run{status: unquote(status)}} = Runs.wait_for_finish("run-1", opts())
      end
    end

    test "returns the unfinished run after :wait_secs" do
      stub_statuses(["RUNNING"])

      assert {:ok, %Run{status: "RUNNING"} = run} =
               Runs.wait_for_finish("run-1", opts(wait_secs: 0))

      refute Runs.finished?(run)
      assert_received {:wait_for_finish, "0"}
    end

    test "returns errors" do
      Req.Test.stub(
        __MODULE__,
        &json(&1, 404, %{"error" => %{"type" => "record-not-found", "message" => "x"}})
      )

      assert {:error, %ApifyClient.Error{type: :not_found_error}} =
               Runs.wait_for_finish("missing", opts())
    end
  end

  test "abort/2 posts to the abort endpoint" do
    test_pid = self()

    Req.Test.stub(__MODULE__, fn conn ->
      send(test_pid, {:request, conn.method, conn.request_path, query(conn)})
      json(conn, 200, %{"data" => %{"id" => "run-1", "status" => "ABORTING"}})
    end)

    assert {:ok, %Run{status: "ABORTING"}} = Runs.abort("run-1", opts(gracefully: true))
    assert_received {:request, "POST", "/v2/actor-runs/run-1/abort", %{"gracefully" => "true"}}
  end

  test "finished?/1 and succeeded?/1" do
    assert Runs.finished?(%Run{status: "SUCCEEDED"})
    assert Runs.finished?(%Run{status: "TIMED-OUT"})
    refute Runs.finished?(%Run{status: "RUNNING"})
    assert Runs.succeeded?(%Run{status: "SUCCEEDED"})
    refute Runs.succeeded?(%Run{status: "FAILED"})
  end
end
