defmodule ApifyClient.ActorsTest do
  use ExUnit.Case, async: true

  import ApifyClient.Test.Stub, only: [json: 3, read_body: 1, header: 2, query: 1]

  alias ApifyClient.Actors
  alias ApifyClient.Schemas.Run
  alias ApifyClient.Test.Stub

  defp opts(extra \\ []), do: Stub.opts(__MODULE__, extra)

  defp run(status), do: %{"id" => "run-1", "status" => status, "defaultDatasetId" => "dataset-1"}

  test "safe_id/1 uses ~ in Actor names" do
    assert Actors.safe_id("apify/web-scraper") == "apify~web-scraper"
    assert Actors.safe_id("apify~web-scraper") == "apify~web-scraper"
    assert Actors.safe_id("vKg4IjxZbEYTYeW8T") == "vKg4IjxZbEYTYeW8T"
  end

  describe "start/3" do
    test "posts the input with run options under their API names" do
      test_pid = self()

      Req.Test.stub(__MODULE__, fn conn ->
        send(test_pid, {:request, conn.request_path, query(conn), read_body(conn)})
        json(conn, 201, %{"data" => run("READY")})
      end)

      input = %{"startUrls" => [%{"url" => "https://example.com"}]}

      assert {:ok, %Run{id: "run-1", status: "READY"}} =
               Actors.start(
                 "apify/web-scraper",
                 input,
                 opts(memory: 1024, max_items: 10, build: "beta")
               )

      assert_received {:request, "/v2/actors/apify~web-scraper/runs", query, body}
      assert query == %{"memory" => "1024", "maxItems" => "10", "build" => "beta"}
      assert JSON.decode!(body) == input
    end

    test "sends no body without input" do
      test_pid = self()

      Req.Test.stub(__MODULE__, fn conn ->
        send(test_pid, {:request, header(conn, "content-type"), read_body(conn)})
        json(conn, 201, %{"data" => run("READY")})
      end)

      assert {:ok, %Run{}} = Actors.start("actor-1", nil, opts())
      assert_received {:request, nil, ""}
    end
  end

  describe "call/3" do
    test "starts the run and waits for it to finish" do
      test_pid = self()

      Req.Test.stub(__MODULE__, fn conn ->
        send(test_pid, {:request, conn.method, conn.request_path, query(conn)})

        case conn.method do
          "POST" -> json(conn, 201, %{"data" => run("READY")})
          "GET" -> json(conn, 200, %{"data" => run("SUCCEEDED")})
        end
      end)

      assert {:ok, %Run{status: "SUCCEEDED"}} =
               Actors.call("apify/web-scraper", %{}, opts(memory: 512))

      assert_received {:request, "POST", "/v2/actors/apify~web-scraper/runs",
                       %{"memory" => "512"} = query}

      refute Map.has_key?(query, "waitForFinish")
      assert_received {:request, "GET", "/v2/actor-runs/run-1", %{"waitForFinish" => "60"}}
    end

    test "returns start errors" do
      Req.Test.stub(
        __MODULE__,
        &json(&1, 404, %{"error" => %{"type" => "record-not-found", "message" => "nope"}})
      )

      assert {:error, %ApifyClient.Error{type: :not_found_error}} =
               Actors.call("missing/actor", %{}, opts())
    end
  end

  test "get/2 uses the safe ID" do
    test_pid = self()

    Req.Test.stub(__MODULE__, fn conn ->
      send(test_pid, {:path, conn.request_path})
      json(conn, 200, %{"data" => %{"id" => "actor-1", "name" => "web-scraper"}})
    end)

    assert {:ok, %ApifyClient.Schemas.ActorResource{name: "web-scraper"}} =
             Actors.get("apify/web-scraper", opts())

    assert_received {:path, "/v2/actors/apify~web-scraper"}
  end
end
