defmodule ApifyClient.TelemetryTest do
  use ExUnit.Case, async: true

  import ApifyClient.Test.Stub, only: [json: 3]

  alias ApifyClient.API
  alias ApifyClient.API.Datasets.Items
  alias ApifyClient.Client
  alias ApifyClient.Logs
  alias ApifyClient.Telemetry
  alias ApifyClient.Test.Stub

  @events [
    [:apify_client, :request, :start],
    [:apify_client, :request, :stop],
    [:apify_client, :request, :exception]
  ]

  setup do
    handler_id = {__MODULE__, make_ref()}
    :ok = :telemetry.attach_many(handler_id, @events, &__MODULE__.handle_event/4, self())
    on_exit(fn -> :telemetry.detach(handler_id) end)
  end

  # Handlers are global; only forward events emitted by the test's own process.
  def handle_event(event, measurements, metadata, test_pid) do
    if self() == test_pid, do: send(test_pid, {:telemetry_event, event, measurements, metadata})
  end

  defp opts(extra \\ []), do: Stub.opts(__MODULE__, extra)

  test "emits bounded lifecycle telemetry for successful requests" do
    Req.Test.stub(__MODULE__, &json(&1, 200, []))

    assert {:ok, []} = Items.list("private-dataset-id", opts())

    assert_receive {:telemetry_event, [:apify_client, :request, :start], start, start_metadata}
    assert start.count == 1
    assert is_integer(start.system_time)
    assert %{method: :get, resource: "datasets", telemetry_ref: telemetry_ref} = start_metadata
    assert map_size(start_metadata) == 3

    assert_receive {:telemetry_event, [:apify_client, :request, :stop], stop, stop_metadata}
    assert stop.count == 1
    assert is_integer(stop.duration)

    assert stop_metadata == %{
             method: :get,
             resource: "datasets",
             outcome: :success,
             status_code: 200,
             telemetry_ref: telemetry_ref
           }
  end

  test "emits error telemetry without API error messages or identifiers" do
    Req.Test.stub(__MODULE__, &json(&1, 429, %{"error" => %{"message" => "secret error detail"}}))

    assert {:error, %ApifyClient.Error{type: :rate_limit_error}} =
             API.Actors.Runs.create("private-actor-id", %{}, opts(max_retries: 0))

    assert_receive {:telemetry_event, [:apify_client, :request, :start], _start, start_metadata}
    assert %{method: :post, resource: "actors", telemetry_ref: telemetry_ref} = start_metadata

    assert_receive {:telemetry_event, [:apify_client, :request, :exception], exception, metadata}
    assert exception.count == 1
    assert is_integer(exception.duration)

    assert metadata == %{
             method: :post,
             resource: "actors",
             outcome: :error,
             error_type: :rate_limit_error,
             status_code: 429,
             telemetry_ref: telemetry_ref
           }
  end

  test "completes stream telemetry when the response arrives" do
    Req.Test.stub(__MODULE__, &Plug.Conn.send_resp(&1, 200, "streamed log"))

    assert {:ok, stream} = Logs.stream("private-run-id", opts())

    assert_receive {:telemetry_event, [:apify_client, :request, :start], _start,
                    %{resource: "logs", telemetry_ref: ref}}

    assert_receive {:telemetry_event, [:apify_client, :request, :stop], _stop,
                    %{resource: "logs", outcome: :success, status_code: 200, telemetry_ref: ^ref}}

    assert Enum.join(stream) == "streamed log"
  end

  test "records raised exceptions and re-raises them" do
    defmodule RaisingJSON do
      @moduledoc false
      def encode_to_iodata!(term), do: JSON.encode_to_iodata!(term)
      def decode(_binary), do: raise("boom")
    end

    Req.Test.stub(__MODULE__, &json(&1, 200, %{"data" => %{}}))

    assert_raise RuntimeError, "boom", fn ->
      API.Runs.get("private-run-id", opts(json_library: RaisingJSON))
    end

    assert_receive {:telemetry_event, [:apify_client, :request, :exception], _exception,
                    %{resource: "actor-runs", outcome: :error, error_type: :unexpected}}
  end

  test "classifies throw and exit failures without recording reasons and emits one terminal event" do
    for {kind, error_type} <- [throw: :throw, exit: :exit] do
      lifecycle = Telemetry.start(:get, "/v2/actor-tasks/private-task-id")
      Telemetry.exception(lifecycle, {kind, "private failure reason"})

      assert_receive {:telemetry_event, [:apify_client, :request, :start], _start,
                      %{telemetry_ref: ref}}

      assert_receive {:telemetry_event, [:apify_client, :request, :exception], _exception,
                      metadata}

      assert metadata == %{
               method: :get,
               resource: "actor-tasks",
               outcome: :error,
               error_type: error_type,
               telemetry_ref: ref
             }

      Telemetry.stop(lifecycle, 200)
      Telemetry.cancel(lifecycle)

      refute_receive {:telemetry_event, [:apify_client, :request, :stop], _, _}
      refute_receive {:telemetry_event, [:apify_client, :request, :exception], _, _}
    end
  end

  test "assigns a unique opaque telemetry ref to every lifecycle" do
    first = Telemetry.start(:get, "/v2/datasets/first")
    second = Telemetry.start(:get, "/v2/datasets/second")

    assert is_reference(first.metadata.telemetry_ref)
    refute first.metadata.telemetry_ref == second.metadata.telemetry_ref

    Telemetry.cancel(first)
    Telemetry.cancel(second)
  end

  test "groups unrecognised request paths into the other resource" do
    Req.Test.stub(__MODULE__, &json(&1, 200, %{}))

    assert {:ok, %{}} =
             Client.request(%{method: :get, url: "/v2/private-resource/unique-id", opts: opts()})

    assert_receive {:telemetry_event, [:apify_client, :request, :start], _start,
                    %{resource: "other"}}
  end
end
