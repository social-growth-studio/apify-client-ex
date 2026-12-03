defmodule ApifyClient.Client.Decoder do
  @moduledoc false

  # Turns decoded JSON into the types the generated operations declare.
  #
  # Types are the readable types oapi_generator writes into `__fields__/1` and the
  # `response:` lists of the generated operations:
  #
  #   * `{Module, :type}` - a schema: a struct for `:t` of a module with a struct,
  #     a plain map (typed map) otherwise. Fields come from `Module.__fields__/1`,
  #     their names in the API from `Module.__json_names__/1`.
  #   * `[type]` - a list
  #   * `{:union, types}` - the type that fits the value (see `pick/2`)
  #   * `{:string, "date-time" | "date" | "time"}` - parsed when valid
  #   * anything else (`:string`, `:integer`, `:map`, `{:const, _}`, ...) - as is
  #
  # Values that don't fit their type are returned unchanged rather than dropped.

  @scalar_tags [:string, :integer, :number, :boolean, :const, :enum, :union, :map, :null]

  @doc """
  Decodes a response body, unwrapping the API's `{"data": ...}` envelope.

  The envelope is only unwrapped when the declared type is one (see
  `envelope/1`); arbitrary JSON such as key-value records or Actor output is
  returned as is even when it has a `"data"` key.
  """
  @spec decode_response(term, term) :: term
  def decode_response(value, type) do
    case envelope(type) do
      {:ok, inner} when is_map(value) -> decode(Map.get(value, "data"), inner)
      _other -> decode(value, type)
    end
  end

  @doc """
  Returns `{:ok, inner}` when `type` is a `{"data": inner}` envelope: a schema
  whose only field is `data`, or a union of such schemas.

  `ApifyClient.Generator.Renderer` applies the same rule to the `@spec`s.
  """
  @spec envelope(term) :: {:ok, term} | :error
  def envelope({:union, types}) do
    inner =
      Enum.map(types, fn type ->
        case envelope(type) do
          {:ok, inner} -> inner
          :error -> nil
        end
      end)

    if Enum.all?(inner), do: {:ok, {:union, inner}}, else: :error
  end

  def envelope(type) do
    with true <- schema?(type),
         [data: inner] <- fields(type) do
      {:ok, inner}
    else
      _other -> :error
    end
  end

  @doc "Decodes `value` as `type`."
  @spec decode(term, term) :: term
  def decode(nil, _type), do: nil

  def decode(value, [type]) when is_list(value), do: Enum.map(value, &decode(&1, type))

  def decode(value, {:union, types}), do: decode(value, pick(value, types))

  def decode(value, {:string, "date-time"}) when is_binary(value) do
    case DateTime.from_iso8601(value) do
      {:ok, datetime, _offset} -> datetime
      {:error, _reason} -> value
    end
  end

  def decode(value, {:string, "date"}) when is_binary(value) do
    case Date.from_iso8601(value) do
      {:ok, date} -> date
      {:error, _reason} -> value
    end
  end

  def decode(value, {:string, "time"}) when is_binary(value) do
    case Time.from_iso8601(value) do
      {:ok, time} -> time
      {:error, _reason} -> value
    end
  end

  def decode(value, {module, type} = schema) when is_map(value) do
    if schema?(schema), do: decode_schema(value, module, type), else: value
  end

  def decode(value, _type), do: value

  defp decode_schema(value, module, type) do
    json_names = module.__json_names__(type)

    fields =
      for {field, field_type} <- module.__fields__(type),
          name = Keyword.fetch!(json_names, field),
          Map.has_key?(value, name) do
        {field, decode(Map.fetch!(value, name), field_type)}
      end

    if type == :t and function_exported?(module, :__struct__, 0) do
      struct(module, fields)
    else
      Map.new(fields)
    end
  end

  # The member of a union that fits `value`. For objects matching several
  # schemas, a schema whose `{:const, _}` fields disagree with the value is ruled
  # out, and the one sharing the most keys with the value wins (first on a tie).
  defp pick(value, types) when is_map(value) do
    case Enum.filter(types, &schema?/1) do
      [] -> if :map in types, do: :map, else: :any
      [schema] -> schema
      schemas -> best_schema(value, schemas)
    end
  end

  defp pick(value, types) when is_list(value) do
    Enum.find(types, :any, &match?([_type], &1))
  end

  defp pick(value, types) when is_binary(value) do
    Enum.find(types, :any, &match?({:string, _format}, &1))
  end

  defp pick(_value, _types), do: :any

  defp best_schema(value, schemas) do
    schemas
    |> Enum.map(&{&1, score(value, &1)})
    |> Enum.reject(fn {_schema, score} -> score == :mismatch end)
    |> case do
      [] -> List.first(schemas)
      scored -> scored |> Enum.max_by(fn {_schema, score} -> score end) |> elem(0)
    end
  end

  defp score(value, {module, type} = schema) do
    json_names = module.__json_names__(type)

    Enum.reduce_while(fields(schema), 0, fn {field, field_type}, score ->
      name = Keyword.fetch!(json_names, field)

      case {field_type, Map.fetch(value, name)} do
        {{:const, const}, {:ok, actual}} when actual != const -> {:halt, :mismatch}
        {_field_type, {:ok, _actual}} -> {:cont, score + 1}
        {_field_type, :error} -> {:cont, score}
      end
    end)
  end

  defp fields({module, type}), do: module.__fields__(type)

  # A generated schema reference, as opposed to tagged types like `{:string, "uri"}`.
  defp schema?({module, type}) when is_atom(module) and is_atom(type) do
    module not in @scalar_tags and Code.ensure_loaded?(module) and
      function_exported?(module, :__fields__, 1) and
      function_exported?(module, :__json_names__, 1)
  end

  defp schema?(_type), do: false
end
