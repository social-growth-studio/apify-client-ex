defmodule ApifyClient.TelemetryTest do
  use ExUnit.Case, async: false

  alias ApifyClient.{Config, HTTPClient}

  @events [
    [:apify_client, :request, :start],
    [:apify_client, :request, :stop],
    [:apify_client, :request, :exception]
  ]

  setup do
    test_pid = self()
    handler_id = {__MODULE__, System.unique_integer([:positive])}
    original_req_options = Application.get_env(:apify_client, :req_options)

    Application.put_env(:apify_client, :req_options, [])

    :ok =
      :telemetry.attach_many(
        handler_id,
        @events,
        &__MODULE__.handle_event/4,
        test_pid
      )

    on_exit(fn ->
      :telemetry.detach(handler_id)
      Application.put_env(:apify_client, :req_options, original_req_options)
    end)

    :ok
  end

  def handle_event(event, measurements, metadata, test_pid) do
    send(test_pid, {:telemetry_event, event, measurements, metadata})
  end

  test "emits bounded lifecycle telemetry for successful requests" do
    bypass = Bypass.open()

    Bypass.expect(bypass, "GET", "/v2/datasets/private-dataset-id/items", fn conn ->
      conn
      |> Plug.Conn.put_resp_content_type("application/json")
      |> Plug.Conn.resp(200, ~s({"data":[]}))
    end)

    client = client_for(bypass)

    assert {:ok, []} =
             HTTPClient.get(
               client,
               "http://localhost:#{bypass.port}/v2/datasets/private-dataset-id/items"
             )

    assert_receive {:telemetry_event, [:apify_client, :request, :start], start, start_metadata}
    assert start.count == 1
    assert is_integer(start.system_time)
    assert %{method: :get, resource: "datasets", telemetry_ref: telemetry_ref} = start_metadata
    assert is_reference(telemetry_ref)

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

    refute Map.has_key?(start_metadata, :url)
    refute Map.has_key?(start_metadata, :token)
  end

  test "emits error telemetry without API error messages or identifiers" do
    bypass = Bypass.open()

    Bypass.expect(bypass, "POST", "/v2/acts/private-actor-id/runs", fn conn ->
      conn
      |> Plug.Conn.put_resp_content_type("application/json")
      |> Plug.Conn.resp(429, ~s({"error":{"message":"secret error detail"}}))
    end)

    client = client_for(bypass)

    assert {:error, %ApifyClient.Error{type: :rate_limit_error}} =
             HTTPClient.post(
               client,
               "http://localhost:#{bypass.port}/v2/acts/private-actor-id/runs",
               %{}
             )

    assert_receive {:telemetry_event, [:apify_client, :request, :start], _start, start_metadata}

    assert %{method: :post, resource: "acts", telemetry_ref: telemetry_ref} = start_metadata
    assert is_reference(telemetry_ref)

    assert_receive {:telemetry_event, [:apify_client, :request, :exception], exception,
                    exception_metadata}

    assert exception.count == 1
    assert is_integer(exception.duration)

    assert exception_metadata == %{
             method: :post,
             resource: "acts",
             outcome: :error,
             error_type: :rate_limit_error,
             status_code: 429,
             telemetry_ref: telemetry_ref
           }
  end

  test "emits telemetry for a fully consumed stream with the actor-tasks resource" do
    bypass = Bypass.open()

    Bypass.expect(bypass, "GET", "/v2/actor-tasks/private-task-id/log", fn conn ->
      Plug.Conn.resp(conn, 200, "streamed log")
    end)

    client = client_for(bypass)

    assert {:ok, stream} =
             HTTPClient.stream(
               client,
               "http://localhost:#{bypass.port}/v2/actor-tasks/private-task-id/log"
             )

    assert ["streamed log"] = Enum.to_list(stream)

    assert_receive {:telemetry_event, [:apify_client, :request, :start], _start, start_metadata}
    assert %{method: :get, resource: "actor-tasks", telemetry_ref: telemetry_ref} = start_metadata
    assert is_reference(telemetry_ref)

    assert_receive {:telemetry_event, [:apify_client, :request, :stop], stop, stop_metadata}
    assert stop.count == 1
    assert is_integer(stop.duration)

    assert stop_metadata == %{
             method: :get,
             resource: "actor-tasks",
             outcome: :success,
             status_code: 200,
             telemetry_ref: telemetry_ref
           }
  end

  test "closes a partially consumed stream as a bounded cancellation" do
    bypass = Bypass.open()

    Bypass.expect(bypass, "GET", "/v2/logs/private-log-id", fn conn ->
      Plug.Conn.resp(conn, 200, "partial log")
    end)

    client = client_for(bypass)

    assert {:ok, stream} =
             HTTPClient.stream(client, "http://localhost:#{bypass.port}/v2/logs/private-log-id")

    assert ["partial log"] = Enum.take(stream, 1)

    assert_receive {:telemetry_event, [:apify_client, :request, :start], _start, start_metadata}
    assert %{method: :get, resource: "logs", telemetry_ref: telemetry_ref} = start_metadata
    assert is_reference(telemetry_ref)

    assert_receive {:telemetry_event, [:apify_client, :request, :exception], _exception,
                    exception_metadata}

    assert exception_metadata == %{
             method: :get,
             resource: "logs",
             outcome: :cancelled,
             error_type: :cancelled,
             telemetry_ref: telemetry_ref
           }
  end

  test "classifies throw and exit lifecycle failures without recording reasons and emits one terminal event" do
    for {kind, error_type} <- [throw: :throw, exit: :exit] do
      lifecycle = ApifyClient.Telemetry.start(:get, "/v2/actor-tasks/private-task-id")
      ApifyClient.Telemetry.exception(lifecycle, {kind, "private failure reason"})

      assert_receive {:telemetry_event, [:apify_client, :request, :start], _start, start_metadata}

      assert %{method: :get, resource: "actor-tasks", telemetry_ref: telemetry_ref} =
               start_metadata

      assert is_reference(telemetry_ref)

      assert_receive {:telemetry_event, [:apify_client, :request, :exception], _exception,
                      exception_metadata}

      assert exception_metadata == %{
               method: :get,
               resource: "actor-tasks",
               outcome: :error,
               error_type: error_type,
               telemetry_ref: telemetry_ref
             }

      ApifyClient.Telemetry.stop(lifecycle, 200)
      ApifyClient.Telemetry.cancel(lifecycle)

      refute_receive {:telemetry_event, [:apify_client, :request, :stop], _, _}
      refute_receive {:telemetry_event, [:apify_client, :request, :exception], _, _}
    end
  end

  test "assigns a unique opaque telemetry ref to every lifecycle" do
    first = ApifyClient.Telemetry.start(:get, "/v2/datasets/first")
    second = ApifyClient.Telemetry.start(:get, "/v2/datasets/second")

    assert is_reference(first.metadata.telemetry_ref)
    assert is_reference(second.metadata.telemetry_ref)
    refute first.metadata.telemetry_ref == second.metadata.telemetry_ref

    assert_receive {:telemetry_event, [:apify_client, :request, :start], _measurements,
                    %{telemetry_ref: first_ref}}

    assert_receive {:telemetry_event, [:apify_client, :request, :start], _measurements,
                    %{telemetry_ref: second_ref}}

    assert first_ref == first.metadata.telemetry_ref
    assert second_ref == second.metadata.telemetry_ref

    ApifyClient.Telemetry.cancel(first)
    ApifyClient.Telemetry.cancel(second)
  end

  test "groups unrecognised request paths into the other resource" do
    bypass = Bypass.open()

    Bypass.expect(bypass, "GET", "/v2/private-resource/unique-id", fn conn ->
      conn
      |> Plug.Conn.put_resp_content_type("application/json")
      |> Plug.Conn.resp(200, ~s({"data":{}}))
    end)

    client = client_for(bypass)

    assert {:ok, %{}} =
             HTTPClient.get(
               client,
               "http://localhost:#{bypass.port}/v2/private-resource/unique-id"
             )

    assert_receive {:telemetry_event, [:apify_client, :request, :start], _start, metadata}
    assert %{method: :get, resource: "other", telemetry_ref: telemetry_ref} = metadata
    assert is_reference(telemetry_ref)
  end

  defp client_for(bypass) do
    Config.new(base_url: "http://localhost:#{bypass.port}")
    |> HTTPClient.new()
  end
end
