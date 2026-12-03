defmodule ApifyClient.ClientTest do
  use ExUnit.Case, async: true

  # Retries log a warning each.
  @moduletag :capture_log

  alias ApifyClient.API.Actors
  alias ApifyClient.API.Actors.Runs, as: ActorRuns
  alias ApifyClient.API.Datasets
  alias ApifyClient.API.Datasets.Items
  alias ApifyClient.API.KeyValueStores.Records
  alias ApifyClient.API.RequestQueues.Head
  alias ApifyClient.API.Runs
  alias ApifyClient.API.Users.Me
  alias ApifyClient.Config
  alias ApifyClient.Error
  alias ApifyClient.Schemas
  alias ApifyClient.Test.Stub

  @run %{
    "id" => "run-1",
    "actId" => "act-1",
    "status" => "SUCCEEDED",
    "startedAt" => "2026-01-02T03:04:05.000Z",
    "finishedAt" => nil,
    "defaultDatasetId" => "dataset-1",
    "pricingInfo" => %{"pricingModel" => "FREE", "startedAt" => "2026-01-01T00:00:00.000Z"},
    "notInTheSpec" => true
  }

  import ApifyClient.Test.Stub, only: [json: 3, read_body: 1, header: 2]

  defp opts(extra \\ []), do: Stub.opts(__MODULE__, extra)

  defp stub(fun), do: Req.Test.stub(__MODULE__, fun)

  describe "requests" do
    test "sends the token, user agent, encoded path and wire-named query params" do
      test_pid = self()

      stub(fn conn ->
        send(test_pid, {:request, conn.method, conn.request_path, conn.query_string, conn})
        json(conn, 200, %{"data" => @run})
      end)

      assert {:ok, _run} = Runs.get("run/1 x", opts(wait_for_finish: 60))

      assert_received {:request, "GET", "/v2/actor-runs/run%2F1%20x", "waitForFinish=60", conn}
      assert header(conn, "authorization") == "Bearer test-token"
      assert header(conn, "user-agent") =~ ~r"^ApifyClient/\S+ \(Elixir/"
    end

    test "sends no authorization header without a token, even with APIFY_TOKEN set" do
      test_pid = self()

      stub(fn conn ->
        send(test_pid, {:authorization, header(conn, "authorization")})
        json(conn, 200, %{"data" => @run})
      end)

      # The token is never read from the environment, so setting it here can't
      # affect other (async) tests; restore it anyway.
      original = System.get_env("APIFY_TOKEN")
      System.put_env("APIFY_TOKEN", "from-env")

      on_exit(fn ->
        if original,
          do: System.put_env("APIFY_TOKEN", original),
          else: System.delete_env("APIFY_TOKEN")
      end)

      assert {:ok, _run} = Runs.get("run-1", Keyword.delete(opts(), :token))
      assert_received {:authorization, nil}
    end

    test "uses the fields of :config, overridden by options" do
      test_pid = self()

      stub(fn conn ->
        send(test_pid, {:authorization, header(conn, "authorization")})
        json(conn, 200, %{"data" => @run})
      end)

      config = Config.new(token: "from-config", user_agent_suffix: "my-app")

      assert {:ok, _run} =
               Runs.get(
                 "run-1",
                 opts() |> Keyword.delete(:token) |> Keyword.put(:config, config)
               )

      assert_received {:authorization, "Bearer from-config"}

      assert {:ok, _run} = Runs.get("run-1", opts(config: config, token: "override"))
      assert_received {:authorization, "Bearer override"}
    end

    test "drops nil query params and joins lists" do
      test_pid = self()

      stub(fn conn ->
        send(test_pid, {:query, URI.decode_query(conn.query_string)})
        json(conn, 200, [])
      end)

      assert {:ok, []} =
               Items.list("dataset-1", opts(fields: ["a", "b"], limit: nil))

      assert_received {:query, %{"fields" => "a,b"} = query}
      refute Map.has_key?(query, "limit")
    end
  end

  describe "responses" do
    test "unwraps the data envelope and decodes schema structs" do
      stub(&json(&1, 200, %{"data" => @run}))

      assert {:ok, %Schemas.Run{} = run} = Runs.get("run-1", opts())
      assert run.id == "run-1"
      assert run.act_id == "act-1"
      assert run.default_dataset_id == "dataset-1"
      assert run.started_at == ~U[2026-01-02 03:04:05.000Z]
      assert run.finished_at == nil
    end

    test "uses the declared success type when the API answers with another 2xx status" do
      # The description declares 201 for locking the queue head.
      Req.Test.stub(__MODULE__, &json(&1, 200, %{"data" => %{"lockSecs" => 60, "items" => []}}))

      assert {:ok, %Schemas.LockedRequestQueueHead{lock_secs: 60, items: []}} =
               Head.lock("queue-1", opts(lock_secs: 60))
    end

    test "picks the union member whose constant fields match" do
      stub(&json(&1, 200, %{"data" => @run}))

      assert {:ok, %Schemas.Run{pricing_info: %Schemas.FreeActorPricingInfo{} = pricing}} =
               Runs.get("run-1", opts())

      assert pricing.pricing_model == "FREE"
      assert pricing.started_at == ~U[2026-01-01 00:00:00.000Z]
    end

    test "unwraps unions of envelopes" do
      stub(
        &json(&1, 200, %{
          "data" => %{"id" => "user-1", "username" => "jane", "email" => "jane@example.com"}
        })
      )

      assert {:ok, %{id: "user-1", username: "jane"} = user} = Me.get(opts())
      assert user.__struct__ in [Schemas.UserPrivateInfo, Schemas.UserProxyInfo]
    end

    test "returns untyped JSON as is, even with a data key" do
      record = %{"data" => [1, 2], "other" => "value"}
      stub(&json(&1, 200, record))

      assert {:ok, ^record} = Records.get("store-1", "INPUT", opts())
    end

    test "returns non-JSON bodies raw" do
      stub(fn conn ->
        conn
        |> Plug.Conn.put_resp_content_type("text/csv")
        |> Plug.Conn.send_resp(200, "a,b\n1,2\n")
      end)

      assert {:ok, "a,b\n1,2\n"} = Items.list("dataset-1", opts(format: "csv"))
    end

    test "returns JSON dataset items as maps" do
      stub(&json(&1, 200, [%{"url" => "https://example.com"}]))

      assert {:ok, [%{"url" => "https://example.com"}]} =
               Items.list("dataset-1", opts())
    end

    test "returns :ok without a response body" do
      stub(&Plug.Conn.send_resp(&1, 204, ""))
      assert :ok = Datasets.delete("dataset-1", opts())
      assert :ok = Actors.delete("actor-1", opts())

      stub(&Plug.Conn.send_resp(&1, 200, ""))
      assert :ok = Records.head("store-1", "INPUT", opts())
    end

    test "returns nil for an empty body where JSON was declared" do
      stub(&Plug.Conn.send_resp(&1, 201, ""))
      assert {:ok, nil} = Items.create("dataset-1", [%{"a" => 1}], opts())
    end
  end

  describe "request bodies" do
    setup do
      test_pid = self()

      stub(fn conn ->
        send(test_pid, {:body, header(conn, "content-type"), read_body(conn)})
        json(conn, 201, %{"data" => @run})
      end)

      :ok
    end

    test "sends structs under wire names without nil fields" do
      body = %Schemas.UpdateDatasetRequest{general_access: "RESTRICTED"}
      assert {:ok, _} = Datasets.update("dataset-1", body, opts())

      assert_received {:body, "application/json", json}
      assert JSON.decode!(json) == %{"generalAccess" => "RESTRICTED"}
    end

    test "sends plain maps unchanged" do
      input = %{"startUrls" => [%{"url" => "https://example.com"}], "max_depth" => 2}
      assert {:ok, %Schemas.Run{}} = ActorRuns.create("apify~web-scraper", input, opts())

      assert_received {:body, "application/json", json}
      assert JSON.decode!(json) == input
    end

    test "sends binaries raw to endpoints that accept any content type" do
      assert {:ok, _} = Records.update("store-1", "note", "héllo", opts())
      assert_received {:body, "text/plain; charset=utf-8", "héllo"}

      assert {:ok, _} =
               Records.update("store-1", "blob", <<0xFF, 0x00>>, opts())

      assert_received {:body, "application/octet-stream", <<0xFF, 0x00>>}
    end

    test "uses the :content_type option" do
      assert {:ok, _} =
               Records.update(
                 "store-1",
                 "image",
                 <<1, 2, 3>>,
                 opts(content_type: "image/png")
               )

      assert_received {:body, "image/png", <<1, 2, 3>>}
    end
  end

  describe "errors" do
    test "maps API errors to ApifyClient.Error" do
      stub(
        &json(&1, 404, %{
          "error" => %{"type" => "record-not-found", "message" => "Run was not found"}
        })
      )

      assert {:error,
              %Error{type: :not_found_error, message: "Run was not found", details: details}} =
               Runs.get("missing", opts())

      assert details.status_code == 404
      assert details.error_type == "record-not-found"
    end

    test "handles error bodies that are a string or not JSON" do
      stub(&json(&1, 400, %{"error" => "Invalid input"}))

      assert {:error, %Error{type: :validation_error, message: "Invalid input"}} =
               Runs.get("x", opts())

      stub(&Plug.Conn.send_resp(&1, 401, "nope"))

      assert {:error,
              %Error{
                type: :authentication_error,
                message: "Authentication failed",
                details: %{body: "nope"}
              }} =
               Runs.get("x", opts())
    end
  end

  describe "retries" do
    defp counting_stub(statuses) do
      counter = :counters.new(1, [])

      stub(fn conn ->
        :counters.add(counter, 1, 1)

        case Enum.at(statuses, :counters.get(counter, 1) - 1, 200) do
          200 ->
            json(conn, 200, %{"data" => @run})

          :transport_error ->
            Req.Test.transport_error(conn, :econnrefused)

          status ->
            json(conn, status, %{"error" => %{"type" => "x", "message" => "status #{status}"}})
        end
      end)

      counter
    end

    test "retries rate limits and server errors for every method" do
      counter = counting_stub([429, 503, 500])
      assert {:ok, %Schemas.Run{}} = Runs.abort("run-1", opts())
      assert :counters.get(counter, 1) == 4
    end

    test "retries network errors" do
      counter = counting_stub([:transport_error])
      assert {:ok, %Schemas.Run{}} = Runs.get("run-1", opts())
      assert :counters.get(counter, 1) == 2
    end

    test "does not retry client errors" do
      counter = counting_stub([400])
      assert {:error, %Error{type: :validation_error}} = Runs.get("run-1", opts())
      assert :counters.get(counter, 1) == 1
    end

    test "gives up after :max_retries" do
      counter = counting_stub([503, 503, 503])

      assert {:error, %Error{type: :server_error, details: %{status_code: 503}}} =
               Runs.get("run-1", opts(max_retries: 2))

      assert :counters.get(counter, 1) == 3
    end

    test "returns network errors once retries run out" do
      counting_stub([:transport_error, :transport_error])

      assert {:error, %Error{type: :network_error, details: %{reason: :econnrefused}}} =
               Runs.get("run-1", opts(max_retries: 1))
    end
  end

  describe "telemetry" do
    setup do
      test_pid = self()
      handler_id = {__MODULE__, make_ref()}

      :telemetry.attach_many(
        handler_id,
        [[:apify_client, :request, :stop], [:apify_client, :request, :exception]],
        &__MODULE__.forward_telemetry/4,
        test_pid
      )

      on_exit(fn -> :telemetry.detach(handler_id) end)
    end

    # Handlers are global; only forward events emitted by the test's own process.
    def forward_telemetry(event, _measurements, metadata, test_pid) do
      if self() == test_pid, do: send(test_pid, {:telemetry, event, metadata})
    end

    test "emits stop and exception events with bounded metadata" do
      stub(&json(&1, 200, %{"data" => @run}))
      assert {:ok, _run} = Runs.get("run-1", opts())

      assert_received {:telemetry, [:apify_client, :request, :stop],
                       %{
                         method: :get,
                         resource: "actor-runs",
                         status_code: 200,
                         outcome: :success
                       }}

      stub(&json(&1, 404, %{"error" => %{"type" => "record-not-found", "message" => "gone"}}))
      assert {:error, _error} = Actors.get("actor-1", opts())

      assert_received {:telemetry, [:apify_client, :request, :exception],
                       %{resource: "actors", status_code: 404, error_type: :not_found_error}}
    end
  end
end
