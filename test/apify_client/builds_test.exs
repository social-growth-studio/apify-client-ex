defmodule ApifyClient.BuildsTest do
  use ExUnit.Case, async: true

  import ApifyClient.Test.Stub, only: [json: 3, query: 1]

  alias ApifyClient.Actors
  alias ApifyClient.Builds
  alias ApifyClient.Schemas.Build
  alias ApifyClient.Test.Stub

  defp opts(extra \\ []), do: Stub.opts(__MODULE__, [poll_interval_ms: 0] ++ extra)

  defp build(status), do: %{"id" => "build-1", "status" => status}

  test "Actors.build/3 starts a build of a version" do
    test_pid = self()

    Req.Test.stub(__MODULE__, fn conn ->
      send(test_pid, {:request, conn.method, conn.request_path, query(conn)})
      json(conn, 201, %{"data" => build("READY")})
    end)

    assert {:ok, %Build{id: "build-1", status: "READY"}} =
             Actors.build("jane/my-actor", "0.1", opts(tag: "beta", use_cache: true))

    assert_received {:request, "POST", "/v2/actors/jane~my-actor/builds",
                     %{"version" => "0.1", "tag" => "beta", "useCache" => "true"}}
  end

  describe "wait_for_finish/2" do
    test "polls until a terminal status" do
      counter = :counters.new(1, [])
      test_pid = self()

      Req.Test.stub(__MODULE__, fn conn ->
        :counters.add(counter, 1, 1)
        send(test_pid, {:request, conn.request_path, query(conn)})
        status = if :counters.get(counter, 1) < 3, do: "RUNNING", else: "SUCCEEDED"
        json(conn, 200, %{"data" => build(status)})
      end)

      assert {:ok, %Build{status: "SUCCEEDED"} = build} =
               Builds.wait_for_finish("build-1", opts())

      assert Builds.succeeded?(build)
      assert :counters.get(counter, 1) == 3
      assert_received {:request, "/v2/actor-builds/build-1", %{"waitForFinish" => "60"}}
    end

    test "returns the unfinished build after :wait_secs" do
      Req.Test.stub(__MODULE__, &json(&1, 200, %{"data" => build("RUNNING")}))

      assert {:ok, %Build{status: "RUNNING"} = build} =
               Builds.wait_for_finish("build-1", opts(wait_secs: 0))

      refute Builds.finished?(build)
    end
  end

  test "abort/2" do
    test_pid = self()

    Req.Test.stub(__MODULE__, fn conn ->
      send(test_pid, {:request, conn.method, conn.request_path})
      json(conn, 200, %{"data" => build("ABORTING")})
    end)

    assert {:ok, %Build{status: "ABORTING"}} = Builds.abort("build-1", opts())
    assert_received {:request, "POST", "/v2/actor-builds/build-1/abort"}
  end

  test "finished?/1 and succeeded?/1" do
    assert Builds.finished?(%Build{status: "FAILED"})
    refute Builds.finished?(%Build{status: "RUNNING"})
    refute Builds.succeeded?(%Build{status: "FAILED"})
  end
end
