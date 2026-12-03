defmodule ApifyClient.TasksTest do
  use ExUnit.Case, async: true

  import ApifyClient.Test.Stub, only: [json: 3, read_body: 1, header: 2, query: 1]

  alias ApifyClient.Schemas.Run
  alias ApifyClient.Schemas.Task
  alias ApifyClient.Tasks
  alias ApifyClient.Test.Stub

  defp opts(extra \\ []), do: Stub.opts(__MODULE__, extra)

  defp run(status), do: %{"id" => "run-1", "status" => status}

  test "safe_id/1 uses ~ in task names" do
    assert Tasks.safe_id("jane/linkedin-search") == "jane~linkedin-search"
    assert Tasks.safe_id("Ft1kXbGAeVXJAEtZq") == "Ft1kXbGAeVXJAEtZq"
  end

  describe "start/3" do
    test "posts input overrides with run options" do
      test_pid = self()

      Req.Test.stub(__MODULE__, fn conn ->
        send(test_pid, {:request, conn.request_path, query(conn), read_body(conn)})
        json(conn, 201, %{"data" => run("READY")})
      end)

      webhooks = [
        %{"eventTypes" => ["ACTOR.RUN.SUCCEEDED"], "requestUrl" => "https://example.com"}
      ]

      assert {:ok, %Run{id: "run-1"}} =
               Tasks.start(
                 "jane/linkedin-search",
                 %{"keyword" => "homeoffice"},
                 opts(memory: 256, webhooks: webhooks)
               )

      assert_received {:request, "/v2/actor-tasks/jane~linkedin-search/runs", query, body}
      assert query["memory"] == "256"
      assert query["webhooks"] |> Base.decode64!() |> JSON.decode!() == webhooks
      assert JSON.decode!(body) == %{"keyword" => "homeoffice"}
    end

    test "sends no body to use the saved input" do
      test_pid = self()

      Req.Test.stub(__MODULE__, fn conn ->
        send(test_pid, {:request, header(conn, "content-type"), read_body(conn)})
        json(conn, 201, %{"data" => run("READY")})
      end)

      assert {:ok, %Run{}} = Tasks.start("task-1", nil, opts())
      assert_received {:request, nil, ""}
    end
  end

  test "call/3 starts the task and waits for the run" do
    test_pid = self()

    Req.Test.stub(__MODULE__, fn conn ->
      send(test_pid, {:request, conn.method, conn.request_path, query(conn)})

      case conn.method do
        "POST" -> json(conn, 201, %{"data" => run("READY")})
        "GET" -> json(conn, 200, %{"data" => run("SUCCEEDED")})
      end
    end)

    assert {:ok, %Run{status: "SUCCEEDED"}} =
             Tasks.call("jane/linkedin-search", nil, opts(timeout: 120))

    assert_received {:request, "POST", "/v2/actor-tasks/jane~linkedin-search/runs",
                     %{"timeout" => "120"} = query}

    refute Map.has_key?(query, "waitForFinish")
    assert_received {:request, "GET", "/v2/actor-runs/run-1", %{"waitForFinish" => "60"}}
  end

  test "get/2 uses the safe ID" do
    test_pid = self()

    Req.Test.stub(__MODULE__, fn conn ->
      send(test_pid, {:path, conn.request_path})
      json(conn, 200, %{"data" => %{"id" => "task-1", "name" => "linkedin-search"}})
    end)

    assert {:ok, %Task{name: "linkedin-search"}} = Tasks.get("jane/linkedin-search", opts())
    assert_received {:path, "/v2/actor-tasks/jane~linkedin-search"}
  end
end
