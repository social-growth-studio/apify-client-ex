defmodule ApifyClient.HTTPClient do
  @moduledoc """
  HTTP client for making requests to the Apify API.
  Uses Req library with retry logic and proper error handling.
  """

  alias ApifyClient.{Config, Error, Telemetry}

  @type t :: %__MODULE__{
          config: Config.t(),
          req: Req.Request.t()
        }

  @enforce_keys [:config, :req]
  defstruct [:config, :req]

  @rate_limit_exceeded_status 429
  @user_agent "ApifyClient/#{Mix.Project.config()[:version]} (Elixir/#{System.version()})"

  @doc """
  Creates a new HTTP client instance.
  """
  @spec new(Config.t()) :: t()
  def new(%Config{} = config) do
    base_url = Config.api_url(config)

    headers = build_headers(config)

    # Get req_options from application config for test stubbing
    req_options = Application.get_env(:apify_client, :req_options, [])

    base_options = [
      base_url: base_url,
      headers: headers,
      receive_timeout: config.timeout_ms,
      max_redirects: 3,
      decoders: json_decoders(config.json_library)
    ]

    req =
      (base_options ++ req_options)
      |> Req.new()
      |> attach_error_handler(config.json_library)

    %__MODULE__{
      config: config,
      req: req
    }
  end

  @doc """
  Performs a GET request.
  """
  @spec get(t(), String.t(), keyword()) :: {:ok, term()} | {:error, Error.t()}
  def get(%__MODULE__{req: req}, path, opts \\ []) do
    request(req, :get, path,
      params: Keyword.get(opts, :params, %{}),
      headers: Keyword.get(opts, :headers, [])
    )
  end

  @doc """
  Performs a POST request.
  """
  @spec post(t(), String.t(), term(), keyword()) :: {:ok, term()} | {:error, Error.t()}
  def post(%__MODULE__{req: req, config: config}, path, body, opts \\ []) do
    req_opts =
      [
        url: path,
        params: Keyword.get(opts, :params, %{}),
        headers: Keyword.get(opts, :headers, [])
      ]
      |> add_body(body, Keyword.get(opts, :content_type, "application/json"), config.json_library)

    request(req, :post, path, req_opts)
  end

  @doc """
  Performs a PUT request.
  """
  @spec put(t(), String.t(), term(), keyword()) :: {:ok, term()} | {:error, Error.t()}
  def put(%__MODULE__{req: req, config: config}, path, body, opts \\ []) do
    req_opts =
      [
        url: path,
        params: Keyword.get(opts, :params, %{}),
        headers: Keyword.get(opts, :headers, [])
      ]
      |> add_body(body, Keyword.get(opts, :content_type, "application/json"), config.json_library)

    request(req, :put, path, req_opts)
  end

  @doc """
  Performs a PATCH request.
  """
  @spec patch(t(), String.t(), term(), keyword()) :: {:ok, term()} | {:error, Error.t()}
  def patch(%__MODULE__{req: req, config: config}, path, body, opts \\ []) do
    req_opts =
      [
        url: path,
        params: Keyword.get(opts, :params, %{}),
        headers: Keyword.get(opts, :headers, [])
      ]
      |> add_body(body, Keyword.get(opts, :content_type, "application/json"), config.json_library)

    request(req, :patch, path, req_opts)
  end

  @doc """
  Performs a DELETE request.
  """
  @spec delete(t(), String.t(), keyword()) :: {:ok, term()} | {:error, Error.t()}
  def delete(%__MODULE__{req: req}, path, opts \\ []) do
    request(req, :delete, path,
      params: Keyword.get(opts, :params, %{}),
      headers: Keyword.get(opts, :headers, [])
    )
  end

  @doc """
  Performs a request for streaming data.
  Returns a Stream that yields chunks of data.
  """
  @spec stream(t(), String.t(), keyword()) :: {:ok, Enumerable.t()} | {:error, Error.t()}
  def stream(%__MODULE__{req: req}, path, opts \\ []) do
    params = Keyword.get(opts, :params, %{})
    headers = Keyword.get(opts, :headers, [])

    stream =
      Stream.resource(
        fn ->
          {:request, Telemetry.start(:get, path), req, path, params, headers}
        end,
        &stream_next/1,
        &stream_after/1
      )

    {:ok, stream}
  end

  # Private functions

  defp request(req, method, path, opts) do
    lifecycle = Telemetry.start(method, path)

    with_lifecycle(lifecycle, fn ->
      response = Req.request(req, opts |> Keyword.put(:url, path) |> Keyword.put(:method, method))
      classify_response_error(lifecycle, response)
      result = handle_response(response, json_library(req))

      emit_request_result(lifecycle, result, response)
      result
    end)
  end

  defp emit_request_result(lifecycle, {:ok, _result}, response) do
    Telemetry.stop(lifecycle, response_status_code(response))
  end

  defp emit_request_result(lifecycle, {:error, error}, _response) do
    Telemetry.exception(lifecycle, error)
  end

  defp response_status_code({:ok, %{status: status}}), do: status
  defp response_status_code(_response), do: nil

  # Req error steps can return an ApifyClient.Error before the legacy response
  # handler raises while formatting it. Classify it without changing that public
  # error behavior; lifecycle completion is idempotent.
  defp classify_response_error(lifecycle, {:error, %Error{} = error}) do
    Telemetry.exception(lifecycle, error)
  end

  defp classify_response_error(_lifecycle, _response), do: :ok

  defp with_lifecycle(lifecycle, fun) do
    fun.()
  rescue
    exception ->
      Telemetry.exception(lifecycle, exception)
      reraise exception, __STACKTRACE__
  catch
    kind, reason ->
      Telemetry.exception(lifecycle, {kind, reason})
      :erlang.raise(kind, reason, __STACKTRACE__)
  end

  defp build_headers(config) do
    base_headers = [
      {"user-agent", build_user_agent(config)},
      {"accept", "application/json"}
    ]

    if config.token do
      [{"authorization", "Bearer #{config.token}"} | base_headers]
    else
      base_headers
    end
  end

  defp build_user_agent(config) do
    case config.user_agent_suffix do
      nil -> @user_agent
      suffix -> "#{@user_agent} #{suffix}"
    end
  end

  # Req's built-in `:json` request option and JSON decoder are hard-wired to
  # Jason, so bodies are encoded and decoded through the configured adapter.
  defp json_decoders(json_library) do
    [json: &json_library.decode/1, json_api: &json_library.decode/1]
  end

  defp json_library(%Req.Request{} = req) do
    Req.Request.fetch_option!(req, :apify_json_library)
  end

  defp attach_error_handler(req, json_library) do
    req
    |> Req.Request.register_options([:on_error, :apify_json_library])
    |> Req.Request.merge_options(apify_json_library: json_library)
    |> Req.Request.append_error_steps(
      handle_http_errors: fn req ->
        case req.response do
          %Req.Response{status: status} = response when status >= 400 ->
            error = build_api_error(response, json_library)
            {req, {:error, error}}

          _ ->
            req
        end
      end
    )
  end

  defp add_body(opts, nil, _content_type, _json_library), do: opts

  defp add_body(opts, body, "application/json" = content_type, json_library) do
    put_body(opts, json_library.encode_to_iodata!(body), content_type)
  end

  defp add_body(opts, body, content_type, _json_library) do
    put_body(opts, body, content_type)
  end

  # A content type set by the caller in `:headers` wins over the default.
  defp put_body(opts, body, content_type) do
    headers = opts |> Keyword.get(:headers, []) |> Enum.to_list()

    headers =
      if Enum.any?(headers, &content_type_header?/1),
        do: headers,
        else: [{"content-type", content_type} | headers]

    opts
    |> Keyword.put(:body, body)
    |> Keyword.put(:headers, headers)
  end

  defp content_type_header?({name, _value}) do
    name |> to_string() |> String.downcase() |> String.replace("_", "-") == "content-type"
  end

  defp handle_response({:ok, %Req.Response{status: status, body: body}}, _json_library)
       when status >= 200 and status < 300 do
    result =
      case body do
        %{"data" => data} -> data
        other -> other
      end

    {:ok, result}
  end

  defp handle_response({:ok, %Req.Response{status: 204}}, _json_library) do
    {:ok, nil}
  end

  defp handle_response({:ok, %Req.Response{} = response}, json_library) do
    {:error, build_api_error(response, json_library)}
  end

  defp handle_response({:error, error}, _json_library) do
    {:error, Error.new(:network_error, Exception.message(error))}
  end

  defp build_api_error(%Req.Response{status: status, body: body}, json_library) do
    {type, message} = parse_error_response(status, decode_error_body(body, json_library))
    Error.new(type, message, %{status_code: status, body: body})
  end

  # Error bodies that Req did not decode (e.g. a non-JSON content type) may
  # still carry a JSON error payload.
  defp decode_error_body(body, json_library) when is_binary(body) do
    case json_library.decode(body) do
      {:ok, decoded} -> decoded
      {:error, _reason} -> body
    end
  end

  defp decode_error_body(body, _json_library), do: body

  defp parse_error_response(@rate_limit_exceeded_status, body) do
    message = get_error_message(body, "Rate limit exceeded")
    {:rate_limit_error, message}
  end

  defp parse_error_response(400, body) do
    message = get_error_message(body, "Bad request")
    {:validation_error, message}
  end

  defp parse_error_response(401, body) do
    message = get_error_message(body, "Authentication failed")
    {:authentication_error, message}
  end

  defp parse_error_response(403, body) do
    message = get_error_message(body, "Access forbidden")
    {:authorization_error, message}
  end

  defp parse_error_response(404, body) do
    message = get_error_message(body, "Resource not found")
    {:not_found_error, message}
  end

  defp parse_error_response(409, body) do
    message = get_error_message(body, "Resource conflict")
    {:conflict_error, message}
  end

  defp parse_error_response(422, body) do
    message = get_error_message(body, "Validation failed")
    {:validation_error, message}
  end

  defp parse_error_response(status, body) when status >= 400 and status < 500 do
    message = get_error_message(body, "Client error")
    {:client_error, message}
  end

  defp parse_error_response(500, body) do
    message = get_error_message(body, "Internal server error")
    {:server_error, message}
  end

  defp parse_error_response(502, body) do
    message = get_error_message(body, "Bad gateway")
    {:server_error, message}
  end

  defp parse_error_response(503, body) do
    message = get_error_message(body, "Service unavailable")
    {:server_error, message}
  end

  defp parse_error_response(504, body) do
    message = get_error_message(body, "Gateway timeout")
    {:timeout_error, message}
  end

  defp parse_error_response(status, body) when status >= 500 do
    message = get_error_message(body, "Server error")
    {:server_error, message}
  end

  defp parse_error_response(_status, body) do
    message = get_error_message(body, "Unknown error")
    {:unknown_error, message}
  end

  defp get_error_message(body, default) when is_map(body) do
    body["error"]["message"] || body["error"] || body["message"] || default
  end

  defp get_error_message(body, _default) when is_binary(body), do: body

  defp get_error_message(_, default), do: default

  # Stream handling functions
  defp handle_stream_response({:ok, %Req.Response{status: status}}, _json_library)
       when status >= 200 and status < 300 do
    receive_stream_chunks()
  end

  defp handle_stream_response({:ok, response}, json_library) do
    {:halt, {:error, build_api_error(response, json_library)}}
  end

  defp handle_stream_response({:error, error}, _json_library) do
    {:halt, {:error, Error.new(:network_error, Exception.message(error))}}
  end

  defp receive_stream_chunks do
    receive do
      {_ref, {:data, data}} ->
        {[data], :continue}

      {_ref, :done} ->
        {:halt, :ok}

      {_ref, {:error, error}} ->
        {:halt, {:error, Error.new(:stream_error, Exception.message(error))}}
    after
      30_000 ->
        {:halt, {:error, Error.new(:timeout_error, "Stream timeout")}}
    end
  end

  defp stream_next({:request, lifecycle, req, path, params, headers}) do
    with_lifecycle(lifecycle, fn ->
      response = Req.get(req, url: path, params: params, headers: headers, into: :self)

      advance_stream(
        lifecycle,
        handle_stream_response(response, json_library(req)),
        response_status_code(response)
      )
    end)
  end

  defp stream_next({:continue, lifecycle, status_code}) do
    with_lifecycle(lifecycle, fn ->
      advance_stream(lifecycle, receive_stream_chunks(), status_code)
    end)
  end

  defp advance_stream(lifecycle, {chunks, :continue}, status_code) when is_list(chunks) do
    {chunks, {:continue, lifecycle, status_code}}
  end

  defp advance_stream(lifecycle, {:halt, :ok}, status_code) do
    Telemetry.stop(lifecycle, status_code)
    {:halt, {:completed, lifecycle}}
  end

  defp advance_stream(lifecycle, {:halt, {:error, error}}, _status_code) do
    Telemetry.exception(lifecycle, error)
    {:halt, {:completed, lifecycle}}
  end

  defp stream_after({:completed, _lifecycle}), do: :ok

  defp stream_after({:request, lifecycle, _req, _path, _params, _headers}) do
    Telemetry.cancel(lifecycle)
  end

  defp stream_after({:continue, lifecycle, _status_code}), do: Telemetry.cancel(lifecycle)
end
