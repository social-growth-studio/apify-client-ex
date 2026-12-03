defmodule ApifyClient.Generator.Renderer do
  @moduledoc """
  `oapi_generator` renderer that makes the generated code idiomatic Elixir.

  The Apify API speaks `camelCase`; the generated client speaks `snake_case`:

    * **Schemas** — struct fields, typespecs and `__fields__/1` use `snake_case`.
      Each schema module also gets `__json_names__/1`, mapping every field to its
      name in the API, which the client uses to decode and encode bodies:

          def __json_names__(:t), do: [default_dataset_id: "defaultDatasetId", ...]

    * **Operations** — path parameters are `snake_case` arguments (`actor_id`)
      and query parameters are `snake_case` options (`max_items: 10`). The
      generated function translates options to the API's names itself, so the
      client receives wire-ready query params:

          query =
            for {key, name} <- [max_items: "maxItems", wait_for_finish: "waitForFinish"],
                Keyword.has_key?(opts, key),
                do: {name, Keyword.fetch!(opts, key)}

    * **Paths** — path parameters are URL-encoded (the stock renderer interpolates
      them raw, which breaks record keys with `/` or spaces).

  > #### Generation-time only {: .neutral}
  >
  > Runs under `mix apify.gen` only; lives in `dev/` because it depends on the
  > dev-only `:oapi_generator`.
  """

  use OpenAPI.Renderer

  alias ApifyClient.Generator.Naming
  alias OpenAPI.Processor.Operation
  alias OpenAPI.Processor.Operation.Param
  alias OpenAPI.Processor.Schema
  alias OpenAPI.Processor.Schema.Field
  alias OpenAPI.Renderer.Util

  #
  # Schemas
  #

  @impl OpenAPI.Renderer
  def render_schema_types(state, schemas) do
    OpenAPI.Renderer.Schema.render_types(state, Enum.map(schemas, &snake_schema/1))
  end

  @impl OpenAPI.Renderer
  def render_schema_struct(state, schemas) do
    OpenAPI.Renderer.Schema.render_struct(state, Enum.map(schemas, &snake_schema/1))
  end

  @impl OpenAPI.Renderer
  def render_schema_field_function(state, schemas) do
    fields_function =
      OpenAPI.Renderer.Schema.render_field_function(state, Enum.map(schemas, &snake_schema/1))

    Util.clean_list([fields_function, render_json_names_function(schemas)])
  end

  defp render_json_names_function([]), do: []

  defp render_json_names_function(schemas) do
    header =
      if Enum.any?(schemas, &(&1.type_name == :t)) do
        quote do
          def __json_names__(type \\ :t)
        end
      end

    clauses =
      schemas
      |> Enum.sort_by(& &1.type_name)
      |> Enum.map(fn %Schema{type_name: type} = schema ->
        names =
          schema
          |> field_names()
          |> Enum.sort_by(fn {_name, snake} -> snake end)
          |> Enum.map(fn {name, snake} -> {String.to_atom(snake), name} end)

        quote do
          def __json_names__(unquote(type)) do
            unquote(names)
          end
        end
      end)

    Util.clean_list([
      quote(do: @doc(false)),
      quote(do: @spec(__json_names__(atom) :: keyword(String.t()))),
      header,
      clauses
    ])
  end

  defp snake_schema(%Schema{fields: fields} = schema) do
    names = field_names(schema)

    fields =
      Enum.map(fields, fn %Field{name: name} = field ->
        %Field{field | name: Map.fetch!(names, name)}
      end)

    %Schema{schema | fields: fields}
  end

  defp field_names(%Schema{fields: fields, module_name: module, type_name: type}) do
    fields
    |> Enum.map(& &1.name)
    |> Naming.snake_map("fields of #{inspect(module)}.#{type}")
  end

  #
  # Operations
  #

  @impl OpenAPI.Renderer
  def render_operation_spec(state, operation) do
    operation = operation |> snake_operation() |> spec_operation(state)
    OpenAPI.Renderer.Operation.render_spec(state, operation)
  end

  @impl OpenAPI.Renderer
  def render_operation_function(state, operation) do
    snake_operation = snake_operation(operation)

    state
    |> OpenAPI.Renderer.Operation.render_function(snake_operation)
    |> Macro.prewalk(fn
      {:=, meta, [{:query, _query_meta, _context} = query, _keyword_take]} ->
        {:=, meta, [query, render_query(operation)]}

      {:url, _url} ->
        {:url, render_url(snake_operation)}

      node ->
        node
    end)
  end

  defp snake_operation(%Operation{} = operation) do
    %Operation{
      request_path: path,
      request_path_parameters: path_params,
      request_query_parameters: query_params
    } = operation

    path_names = path_params |> Enum.map(& &1.name) |> Naming.snake_map("path of #{path}")
    query_names = query_params |> Enum.map(& &1.name) |> Naming.snake_map("query of #{path}")

    path =
      Enum.reduce(path_names, path, fn {name, snake}, path ->
        String.replace(path, "{#{name}}", "{#{snake}}")
      end)

    %Operation{
      operation
      | request_path: path,
        request_path_parameters: Enum.map(path_params, &rename_param(&1, path_names)),
        request_query_parameters: Enum.map(query_params, &rename_param(&1, query_names))
    }
  end

  defp rename_param(%Param{name: name} = param, names) do
    %Param{param | name: Map.fetch!(names, name)}
  end

  #
  # Specs: describe what ApifyClient.Client returns, not the raw wire format
  #

  # * `{"data": ...}` envelopes are unwrapped (same rule as
  #   `ApifyClient.Client.Decoder.envelope/1`)
  # * `204` responses carry no body: `:ok`
  # * responses that can be any content type (`*/*`: key-value records; Actor
  #   output from `run-sync`) are `any`, and so are request bodies that accept
  #   any content type (key-value records, Actor input)
  # * untyped JSON objects may come back empty: `map | nil`
  # * JSON request bodies also take plain maps, sent as they are
  defp spec_operation(%Operation{} = operation, state) do
    %Operation{request_body: request_body, responses: responses} = operation

    %Operation{
      operation
      | request_body: spec_request_body(request_body),
        responses: Enum.map(responses, &spec_response(&1, operation, state))
    }
  end

  defp spec_request_body([]), do: []

  defp spec_request_body(request_body) do
    if Enum.any?(request_body, fn {content_type, _type} -> not json?(content_type) end) do
      [{"*/*", :any}]
    else
      Enum.map(request_body, fn {content_type, type} -> {content_type, or_map(type)} end)
    end
  end

  defp or_map({:array, type}), do: {:array, or_map(type)}
  defp or_map(:map), do: :map
  defp or_map(type), do: {:union, [type, :map]}

  defp spec_response({204, _schemas}, _operation, _state), do: {204, %{}}

  defp spec_response({status, schemas}, operation, state)
       when status in 200..299 and map_size(schemas) > 0 do
    if Map.has_key?(schemas, "*/*") or String.ends_with?(operation.request_path, "/run-sync") do
      {status, %{"*/*" => :any}}
    else
      {status,
       Map.new(schemas, fn {content_type, type} -> {content_type, spec_type(type, state)} end)}
    end
  end

  defp spec_response(response, _operation, _state), do: response

  defp spec_type(type, state) do
    case unwrap_envelope(type, state) do
      :map -> {:union, [:map, :null]}
      type -> type
    end
  end

  defp unwrap_envelope({:union, types} = union, state) do
    unwrapped = Enum.map(types, &unwrap_envelope(&1, state))

    if Enum.all?(Enum.zip(types, unwrapped), fn {type, inner} -> type != inner end),
      do: {:union, unwrapped},
      else: union
  end

  defp unwrap_envelope(ref, state) when is_reference(ref) do
    case Map.get(state.schemas, ref) do
      %Schema{fields: [%Field{name: "data", type: inner}]} -> inner
      _other -> ref
    end
  end

  defp unwrap_envelope(type, _state), do: type

  defp json?(content_type) do
    mime = content_type |> String.split(";") |> hd() |> String.trim() |> String.downcase()
    mime == "application/json" or String.ends_with?(mime, "+json")
  end

  # Takes the snake_case options and emits them under the API's names.
  defp render_query(%Operation{request_query_parameters: query_params}) do
    names =
      query_params
      |> Enum.map(fn %Param{name: name} -> {String.to_atom(Naming.snake(name)), name} end)
      |> Enum.sort()

    quote do
      for {key, name} <- unquote(names),
          Keyword.has_key?(opts, key),
          do: {name, Keyword.fetch!(opts, key)}
    end
  end

  # "/v2/actors/{actor_id}/runs" => "/v2/actors/#{URI.encode(...)}/runs"
  defp render_url(%Operation{request_path: path}) do
    parts =
      ~r/\{[^}]+\}/
      |> Regex.split(path, include_captures: true, trim: true)
      |> Enum.map(fn
        "{" <> name ->
          variable = Macro.var(name |> String.trim_trailing("}") |> String.to_atom(), nil)

          {:<<>>, _meta, [interpolation]} =
            quote do
              "#{URI.encode(to_string(unquote(variable)), &URI.char_unreserved?/1)}"
            end

          interpolation

        literal ->
          literal
      end)

    if Enum.all?(parts, &is_binary/1), do: Enum.join(parts), else: {:<<>>, [], parts}
  end
end
