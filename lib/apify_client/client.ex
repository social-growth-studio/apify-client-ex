defmodule ApifyClient.Client do
  @moduledoc """
  Runtime client behind the generated `ApifyClient.API.*` operations.

  Every generated function ends in `ApifyClient.Client.request/1`, which sends the
  request with `Req`, retries rate limits and server errors, and decodes the
  response into the declared `ApifyClient.Schemas.*` structs.

  ## Options

  These options are accepted by every generated function, next to the
  operation's own options:

    * `:config` - an `ApifyClient.Config` to use. The options below override
      its fields.
    * `:token`, `:base_url`, `:timeout_ms`, `:max_retries`,
      `:min_delay_between_retries_ms`, `:user_agent_suffix`, `:json_library` -
      see `ApifyClient.Config.new/1`. Without `:config` or `:token`, the token is
      read from the `APIFY_TOKEN` environment variable.
    * `:content_type` - content type of the request body (see "Request bodies")
    * `:req_options` - extra `Req` options for this request. They are merged
      over `config :apify_client, :req_options`, which tests can use to route
      every request to a stub:

          config :apify_client, req_options: [plug: {Req.Test, MyApp.Apify}]

  ## Responses

    * The API's `{"data": ...}` envelope is removed: `ApifyClient.API.Runs.get/2`
      returns `{:ok, %ApifyClient.Schemas.Run{}}`.
    * JSON is decoded into the declared schema structs (snake_case fields,
      `DateTime`s for timestamps). Untyped JSON such as Actor input, key-value
      records or Actor output stays as decoded JSON (string keys).
    * Non-JSON responses (logs, CSV/XLSX/JSONL dataset items, record files,
      zip archives) are returned as the raw binary.
    * Operations without a response body (`204`, `HEAD`) return `:ok`.
    * Errors are `{:error, %ApifyClient.Error{}}`, for API errors with the
      status code in `details.status_code` and the API's error type (such as
      `"record-not-found"`) in `details.error_type`.

  ## Request bodies

  Schema structs are sent under the API's field names, leaving out `nil` fields;
  plain maps are sent unchanged, so they use the API's own (camelCase) names.
  Endpoints that accept any content type (key-value records, Actor input) send a
  binary body as it is; pass `:content_type` to set its type, for example
  `content_type: "image/png"`.

  ## Retries

  Rate limits (429), server errors (5xx) and network errors are retried up to
  `:max_retries` times for every method, waiting a random time between `d` and
  `2d` milliseconds, where `d` starts at `:min_delay_between_retries_ms` and
  doubles with every retry. This is the backoff the Apify API documentation
  recommends and the official JavaScript client uses.
  """

  alias ApifyClient.Client.Decoder
  alias ApifyClient.Client.Encoder
  alias ApifyClient.Config
  alias ApifyClient.Error
  alias ApifyClient.Telemetry

  @user_agent "ApifyClient/#{Mix.Project.config()[:version]} (Elixir/#{System.version()})"

  @typedoc "The request description every generated operation passes to `request/1`."
  @type operation :: %{
          required(:method) => :get | :post | :put | :patch | :delete | :head,
          required(:url) => String.t(),
          required(:opts) => keyword,
          optional(:args) => keyword,
          optional(:call) => {module, atom},
          optional(:query) => [{String.t(), term}],
          optional(:body) => term,
          optional(:request) => [{String.t(), term}],
          optional(:response) => [{integer | :default, term}]
        }

  @doc """
  Performs a generated operation. Called by the generated `ApifyClient.API.*`
  functions; see the module documentation for options and return values.
  """
  @spec request(operation) :: :ok | {:ok, term} | {:error, Error.t()}
  def request(%{method: method, url: url, opts: opts} = operation) do
    config = config(opts)
    lifecycle = Telemetry.start(method, url)

    try do
      {result, status} =
        operation
        |> build_request(config)
        |> Req.request()
        |> handle_response(operation, config)

      case result do
        {:error, error} -> Telemetry.exception(lifecycle, error)
        _ok -> Telemetry.stop(lifecycle, status)
      end

      result
    rescue
      exception ->
        Telemetry.exception(lifecycle, exception)
        reraise exception, __STACKTRACE__
    catch
      kind, reason ->
        Telemetry.exception(lifecycle, {kind, reason})
        :erlang.raise(kind, reason, __STACKTRACE__)
    end
  end

  @doc """
  Performs `operation` and returns the response body as a stream of chunks.

  The request is made right away: errors (including the status of the response)
  come back as `{:error, %ApifyClient.Error{}}`. The chunks arrive in the
  caller's mailbox, so the stream must be consumed by the process that called
  this function. Telemetry completes once the response headers arrive.
  """
  @spec stream(operation) :: {:ok, Enumerable.t()} | {:error, Error.t()}
  def stream(%{method: method, url: url, opts: opts} = operation) do
    config = config(opts)
    lifecycle = Telemetry.start(method, url)

    try do
      operation
      |> build_request(config)
      |> Req.merge(into: :self)
      |> Req.request()
      |> handle_stream_response(lifecycle, config)
    rescue
      exception ->
        Telemetry.exception(lifecycle, exception)
        reraise exception, __STACKTRACE__
    catch
      kind, reason ->
        Telemetry.exception(lifecycle, {kind, reason})
        :erlang.raise(kind, reason, __STACKTRACE__)
    end
  end

  defp handle_stream_response(result, lifecycle, config) do
    case result do
      {:ok, %Req.Response{status: status, body: body}} when status in 200..299 ->
        Telemetry.stop(lifecycle, status)
        {:ok, body}

      {:ok, %Req.Response{body: body} = response} ->
        body = if is_binary(body), do: body, else: Enum.join(body)
        error = api_error(%{response | body: body}, config)
        Telemetry.exception(lifecycle, error)
        {:error, error}

      {:error, exception} ->
        error = transport_error(exception)
        Telemetry.exception(lifecycle, error)
        {:error, error}
    end
  end

  @doc """
  The options in `opts` that configure the connection (`:config`, the
  `ApifyClient.Config` keys, `:req_options` and a replacement `:client`
  module), for passing them on to another call.
  """
  @spec connection_opts(keyword) :: keyword
  def connection_opts(opts),
    do: Keyword.take(opts, [:client, :config, :req_options | Config.keys()])

  #
  # Request
  #

  @doc """
  The `ApifyClient.Config` for `opts`: `:config` (or `ApifyClient.Config.new/1`
  defaults) with the config options in `opts` applied on top.
  """
  @spec config(keyword) :: Config.t()
  def config(opts) do
    overrides = Keyword.take(opts, Config.keys())

    case Keyword.get(opts, :config) do
      %Config{} = config ->
        config |> Map.from_struct() |> Map.to_list() |> Keyword.merge(overrides)

      nil ->
        overrides
    end
    |> Config.new()
  end

  defp build_request(operation, config) do
    %{method: method, url: url, opts: opts} = operation

    [
      method: method,
      base_url: config.base_url,
      url: url,
      params: Encoder.query(Map.get(operation, :query, [])),
      headers: headers(config),
      receive_timeout: config.timeout_ms,
      decode_body: false,
      retry: &retry?/2,
      retry_delay: &retry_delay(&1, config.min_delay_between_retries_ms),
      max_retries: config.max_retries
    ]
    |> Req.new()
    |> put_body(operation, config)
    |> Req.merge(Application.get_env(:apify_client, :req_options, []))
    |> Req.merge(Keyword.get(opts, :req_options, []))
  end

  defp headers(%Config{token: token} = config) do
    user_agent =
      case config.user_agent_suffix do
        nil -> @user_agent
        suffix -> "#{@user_agent} #{suffix}"
      end

    headers = [{"user-agent", user_agent}]
    if token, do: [{"authorization", "Bearer #{token}"} | headers], else: headers
  end

  # `nil` means no body, e.g. starting an Actor without input (it then uses its
  # default input).
  defp put_body(request, %{body: nil}, _config), do: request

  defp put_body(request, %{body: body} = operation, config) do
    {content_type, body} =
      Encoder.body(body, Map.get(operation, :request), operation.opts, config.json_library)

    request
    |> Req.Request.put_header("content-type", content_type)
    |> Map.put(:body, body)
  end

  defp put_body(request, _operation, _config), do: request

  defp retry?(_request, %Req.Response{status: status}), do: status == 429 or status in 500..599
  defp retry?(_request, %Req.TransportError{}), do: true
  defp retry?(_request, %Req.HTTPError{}), do: true
  defp retry?(_request, _exception), do: false

  # Random delay in [d, 2d) with d = min_delay * 2^retry_count.
  defp retry_delay(retry_count, min_delay) do
    delay = min_delay * Integer.pow(2, retry_count)
    delay + :rand.uniform(max(delay, 1)) - 1
  end

  #
  # Response
  #

  defp handle_response({:ok, %Req.Response{status: status} = response}, operation, config)
       when status in 200..299 do
    {decode_success(response, operation, config), status}
  end

  defp handle_response({:ok, %Req.Response{status: status} = response}, _operation, config) do
    {{:error, api_error(response, config)}, status}
  end

  defp handle_response({:error, exception}, _operation, _config) do
    {{:error, transport_error(exception)}, nil}
  end

  defp decode_success(%Req.Response{status: status, body: body} = response, operation, config) do
    type = response_type(operation, status)

    cond do
      status == 204 or operation.method == :head or type == :null ->
        :ok

      body in ["", nil] ->
        {:ok, empty_value(type)}

      json?(response) ->
        case config.json_library.decode(body) do
          {:ok, json} -> {:ok, Decoder.decode_response(json, type)}
          {:error, exception} -> {:error, invalid_json_error(response, exception)}
        end

      true ->
        {:ok, body}
    end
  end

  # An empty body is "" where text was declared (an empty log), nil otherwise.
  defp empty_value(:string), do: ""
  defp empty_value({:string, _format}), do: ""
  defp empty_value(_type), do: nil

  # The declared type for `status`. The API doesn't always answer with the
  # success status the description declares (200 vs 201), so a 2xx status
  # without a declaration of its own uses the declared success type.
  defp response_type(operation, status) do
    responses = Map.get(operation, :response, [])

    found =
      List.keyfind(responses, status, 0) ||
        (status in 200..299 && Enum.find(responses, &match?({s, _type} when s in 200..299, &1))) ||
        List.keyfind(responses, :default, 0)

    case found do
      {_status, type} -> type
      _none -> :any
    end
  end

  defp json?(response) do
    response
    |> Req.Response.get_header("content-type")
    |> Enum.any?(&Encoder.json_content_type?/1)
  end

  #
  # Errors
  #

  defp api_error(%Req.Response{status: status} = response, config) do
    body = decode_error_body(response, config)
    {type, default_message} = error_type(status)

    {error_type, message} =
      case body do
        %{"error" => %{} = error} -> {error["type"], error["message"]}
        %{"error" => error} when is_binary(error) -> {nil, error}
        %{"message" => message} when is_binary(message) -> {nil, message}
        _other -> {nil, nil}
      end

    details =
      %{status_code: status, body: body}
      |> then(&if error_type, do: Map.put(&1, :error_type, error_type), else: &1)

    Error.new(type, message || default_message, details)
  end

  defp decode_error_body(%Req.Response{body: body}, config) when is_binary(body) and body != "" do
    case config.json_library.decode(body) do
      {:ok, decoded} -> decoded
      {:error, _exception} -> body
    end
  end

  defp decode_error_body(%Req.Response{body: body}, _config), do: body

  defp error_type(400), do: {:validation_error, "Bad request"}
  defp error_type(401), do: {:authentication_error, "Authentication failed"}
  defp error_type(403), do: {:authorization_error, "Access forbidden"}
  defp error_type(404), do: {:not_found_error, "Resource not found"}
  defp error_type(408), do: {:timeout_error, "Request timeout"}
  defp error_type(409), do: {:conflict_error, "Resource conflict"}
  defp error_type(422), do: {:validation_error, "Validation failed"}
  defp error_type(429), do: {:rate_limit_error, "Rate limit exceeded"}
  defp error_type(504), do: {:timeout_error, "Gateway timeout"}
  defp error_type(status) when status in 400..499, do: {:client_error, "Client error"}
  defp error_type(status) when status in 500..599, do: {:server_error, "Server error"}
  defp error_type(_status), do: {:unknown_error, "Unexpected response"}

  defp transport_error(%Req.TransportError{reason: :timeout} = exception) do
    Error.new(:timeout_error, Exception.message(exception), %{reason: :timeout})
  end

  defp transport_error(%Req.TransportError{reason: reason} = exception) do
    Error.new(:network_error, Exception.message(exception), %{reason: reason})
  end

  defp transport_error(exception) when is_exception(exception) do
    Error.new(:network_error, Exception.message(exception))
  end

  defp invalid_json_error(%Req.Response{status: status}, exception) do
    Error.new(:unknown_error, "Invalid JSON in response: #{Exception.message(exception)}", %{
      status_code: status
    })
  end
end
