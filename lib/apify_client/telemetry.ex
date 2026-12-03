defmodule ApifyClient.Telemetry do
  @moduledoc """
  Bounded `:telemetry` lifecycle events for Apify API operations.

  The client depends only on standard Elixir `:telemetry`. Applications may
  translate these events into traces, metrics, logs, or another observability
  backend.

  ## Events

  * `[:apify_client, :request, :start]` is emitted before an HTTP request.
    Measurements contain `:system_time` and `:count`.
  * `[:apify_client, :request, :stop]` is emitted for successful 2xx responses.
    Measurements contain `:duration` in native time units and `:count`.
  * `[:apify_client, :request, :exception]` is emitted for API, transport,
    streaming, cancellation, and unexpected errors. Measurements contain
    `:duration` in native time units and `:count`.

  Every event includes a unique opaque `:telemetry_ref`, plus only bounded
  `:method` and `:resource` values. `:telemetry_ref` correlates a lifecycle's
  start and completion events and must not be used as a metric label or span
  attribute. `:resource` is restricted to fixed top-level Apify resource names (or
  `"other"`), so identifiers, query parameters, API tokens, arbitrary URLs,
  and error messages never become metric labels. Completion events add
  `:status_code` and `:outcome`; non-successful completions add a bounded
  `:error_type`.
  """

  alias ApifyClient.Error

  @known_resources MapSet.new(~w(
    actor-builds
    actor-oauth-accounts
    actor-runs
    actor-tasks
    actors
    acts
    browser-info
    builds
    datasets
    integrations
    key-value-stores
    logs
    request-queues
    schedules
    store
    tasks
    tools
    users
    webhook-dispatches
    webhooks
  ))

  @type request_metadata :: %{
          method: :delete | :get | :head | :patch | :post | :put,
          resource: String.t(),
          telemetry_ref: reference()
        }

  @type lifecycle :: %{
          completion: :atomics.atomics_ref(),
          metadata: request_metadata(),
          start_time: integer()
        }

  @doc false
  @spec start(:delete | :get | :head | :patch | :post | :put, String.t()) :: lifecycle()
  def start(method, path) do
    metadata = %{method: method, resource: resource(path), telemetry_ref: make_ref()}

    :telemetry.execute(
      [:apify_client, :request, :start],
      %{system_time: System.system_time(), count: 1},
      metadata
    )

    %{
      completion: :atomics.new(1, []),
      metadata: metadata,
      start_time: System.monotonic_time()
    }
  end

  @doc false
  @spec stop(lifecycle(), non_neg_integer() | nil) :: :ok
  def stop(lifecycle, status_code) do
    complete(lifecycle, %{outcome: :success, status_code: status_code})
  end

  @doc false
  @spec exception(lifecycle(), Error.t() | Exception.t() | term()) :: :ok
  def exception(lifecycle, error) do
    complete(lifecycle, %{outcome: :error} |> Map.merge(error_metadata(error)))
  end

  @doc false
  @spec cancel(lifecycle()) :: :ok
  def cancel(lifecycle) do
    complete(lifecycle, %{outcome: :cancelled, error_type: :cancelled})
  end

  defp complete(%{completion: completion} = lifecycle, completion_metadata) do
    case :atomics.compare_exchange(completion, 1, 0, 1) do
      :ok ->
        metadata = Map.merge(lifecycle.metadata, completion_metadata)

        event =
          case metadata.outcome do
            :success -> :stop
            _ -> :exception
          end

        :telemetry.execute(
          [:apify_client, :request, event],
          %{duration: System.monotonic_time() - lifecycle.start_time, count: 1},
          metadata
        )

      _ ->
        :ok
    end

    :ok
  end

  defp maybe_put(attributes, _key, nil), do: attributes
  defp maybe_put(attributes, key, value), do: Map.put(attributes, key, value)

  defp resource(path) do
    path
    |> URI.parse()
    |> Map.get(:path, "")
    |> String.split("/", trim: true)
    |> drop_api_version()
    |> List.first()
    |> normalize_resource()
  end

  defp drop_api_version(["v2" | segments]), do: segments
  defp drop_api_version(segments), do: segments

  defp normalize_resource(resource) when is_binary(resource) do
    if MapSet.member?(@known_resources, resource), do: resource, else: "other"
  end

  defp normalize_resource(_resource), do: "other"

  defp error_metadata(%Error{type: type, details: details}) do
    %{error_type: type}
    |> maybe_put(:status_code, details[:status_code])
  end

  defp error_metadata({kind, _reason}) when kind in [:throw, :exit], do: %{error_type: kind}
  defp error_metadata(_error), do: %{error_type: :unexpected}
end
