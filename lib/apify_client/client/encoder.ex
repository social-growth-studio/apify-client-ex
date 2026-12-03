defmodule ApifyClient.Client.Encoder do
  @moduledoc false

  # Builds request bodies and query strings for the generated operations.

  @doc """
  Returns `{content_type, body}` for a request body.

    * A caller-supplied `:content_type` option wins: binaries are sent as they
      are, anything else is encoded as JSON under that content type.
    * Endpoints that accept any content type (`*/*`: key-value records, Actor
      input) send binaries as they are: `text/plain; charset=utf-8` for valid
      UTF-8, `application/octet-stream` otherwise (as the JavaScript client does).
    * Everything else is JSON. Schema structs are sent under the API's field
      names, leaving out `nil` fields; plain maps are sent unchanged.
  """
  @spec body(term, [{String.t(), term}] | nil, keyword, module) :: {String.t(), iodata}
  def body(body, request_types, opts, json_library) do
    content_type = opts[:content_type]

    cond do
      content_type && is_binary(body) ->
        {content_type, body}

      content_type ->
        {content_type, json(body, json_library)}

      is_binary(body) and accepts_raw?(request_types) ->
        {raw_content_type(body), body}

      true ->
        {"application/json", json(body, json_library)}
    end
  end

  @doc """
  Prepares query params: drops `nil`s, joins lists with commas (the API's
  format for e.g. `fields`) and formats dates.
  """
  @spec query([{String.t(), term}]) :: [{String.t(), String.t() | number | boolean}]
  def query(params) do
    for {name, value} <- params, value != nil, do: {name, query_value(value)}
  end

  @doc """
  Converts a value to JSON-ready terms: schema structs become maps keyed by the
  API's field names, calendar types become ISO 8601 strings.
  """
  @spec to_wire(term) :: term
  def to_wire(%module{} = value) when module in [DateTime, NaiveDateTime, Date, Time] do
    module.to_iso8601(value)
  end

  def to_wire(%module{} = struct) do
    if function_exported?(module, :__json_names__, 1) do
      # `value <- [...]` rather than `value = ...`: a match in a comprehension
      # also filters, which would drop `false` fields.
      for {field, name} <- module.__json_names__(:t),
          value <- [Map.get(struct, field)],
          value != nil,
          into: %{},
          do: {name, to_wire(value)}
    else
      struct
    end
  end

  def to_wire(map) when is_map(map),
    do: Map.new(map, fn {key, value} -> {key, to_wire(value)} end)

  def to_wire(list) when is_list(list), do: Enum.map(list, &to_wire/1)
  def to_wire(value), do: value

  @doc "Whether `content_type` is JSON (`application/json` or `*/*+json`)."
  @spec json_content_type?(String.t() | nil) :: boolean
  def json_content_type?(nil), do: false

  def json_content_type?(content_type) do
    mime = content_type |> String.split(";") |> hd() |> String.trim() |> String.downcase()
    mime == "application/json" or String.ends_with?(mime, "+json")
  end

  defp json(body, json_library), do: body |> to_wire() |> json_library.encode_to_iodata!()

  defp accepts_raw?(request_types) do
    Enum.any?(request_types || [], fn {content_type, _type} ->
      not json_content_type?(content_type)
    end)
  end

  defp raw_content_type(body) do
    if String.valid?(body), do: "text/plain; charset=utf-8", else: "application/octet-stream"
  end

  defp query_value(list) when is_list(list), do: Enum.map_join(list, ",", &query_value/1)

  defp query_value(%module{} = value) when module in [DateTime, NaiveDateTime, Date, Time],
    do: module.to_iso8601(value)

  defp query_value(value), do: value
end
