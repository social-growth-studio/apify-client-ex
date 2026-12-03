defmodule ApifyClient.Generator.Processor do
  @moduledoc """
  `oapi_generator` processor that names operations after their URL path.

  Apify's operation IDs are flat (`actor_runs_last_dataset_items_get`) and its tags
  overlap (every storage endpoint is also tagged "Actor Runtime API/..."), so neither
  gives usable modules. Names are derived from the path instead:

    * every static segment that is a resource becomes a module segment:
      `/v2/actors/{actorId}/runs` => `API.Actors.Runs`
    * the function name follows the method and whether the path ends in a
      collection or an item:

      | Request                  | Function     |
      | ------------------------ | ------------ |
      | `GET` collection         | `list`       |
      | `POST` collection        | `create`     |
      | `GET` item or singleton  | `get`        |
      | `PUT`/`PATCH`            | `update`     |
      | `DELETE`                 | `delete`     |
      | `HEAD`                   | `head`       |

    * a trailing segment with a single method that is not a resource is an action
      on its parent: `POST /v2/actor-runs/{runId}/abort` => `API.Runs.abort/2`
    * top-level `actor-runs`, `actor-builds` and `actor-tasks` become `Runs`,
      `Builds` and `Tasks`, as in the official JavaScript client (`client.run(id)`,
      `client.builds()`, `client.task(id)`); the runs of one Actor stay under
      `API.Actors.Runs`

  A static segment is a resource when it is top-level, has sub-paths, has more than
  one method, or is a collection (followed by an `{id}` somewhere, or a plural name
  with a `GET`). Cases the rules get wrong go into `@overrides`.

  Operations that only duplicate another one under a different method (summaries
  ending in "(POST)" or "(GET)", e.g. "Update Actor version (POST)") are skipped,
  as are deprecated operations (`ignore: [:deprecated_operations]`).

  Schema structs are placed under `ApifyClient.Schemas`.

  > #### Generation-time only {: .neutral}
  >
  > Runs under `mix apify.gen` only; lives in `dev/` because it depends on the
  > dev-only `:oapi_generator`.
  """

  use OpenAPI.Processor

  alias ApifyClient.Generator.Naming
  alias OpenAPI.Processor.Operation.Param
  alias OpenAPI.Processor.Schema
  alias OpenAPI.Spec.Path.Item, as: PathItem
  alias OpenAPI.Spec.Path.Operation, as: OperationSpec

  @methods [:get, :post, :put, :patch, :delete, :head]

  @docs_url "https://docs.apify.com"

  # Plural-looking segments that name a single resource, not a collection.
  @singular ~w(limits statistics)

  # Top-level path segments named like the official JavaScript client.
  @top_level_modules %{
    "actor-runs" => "Runs",
    "actor-builds" => "Builds",
    "actor-tasks" => "Tasks"
  }

  # {method, path} => {module segments below `API`, function name}
  @overrides %{
    {:get, "/v2/store"} => {["Store"], :list}
  }

  @reserved_words ~w(after and catch do else end false fn in nil not or rescue true when)a

  @impl OpenAPI.Processor
  def ignore_operation?(state, %OperationSpec{} = operation_spec) do
    alias_operation?(operation_spec) or
      OpenAPI.Processor.ignore_operation?(state, operation_spec)
  end

  @impl OpenAPI.Processor
  def operation_module_names(state, %OperationSpec{} = operation_spec) do
    {segments, _function} = name(state, operation_spec)
    [Module.concat(["API" | segments])]
  end

  @impl OpenAPI.Processor
  def operation_function_name(state, %OperationSpec{} = operation_spec) do
    {_segments, function} = name(state, operation_spec)
    function
  end

  @impl OpenAPI.Processor
  def operation_docstring(state, operation_spec, query_params) do
    query_params =
      Enum.map(query_params, fn %Param{name: name} = param ->
        %Param{param | name: Naming.snake(name)}
      end)

    state
    |> OpenAPI.Processor.operation_docstring(operation_spec, query_params)
    |> absolute_links()
  end

  # The descriptions link relative to docs.apify.com, which breaks on HexDocs:
  #
  #   [log](/api/v2/log-get)              => https://docs.apify.com/api/v2/log-get
  #   [pagination](#/introduction/pagination) => https://docs.apify.com/api/v2#pagination
  #   [lock](#/request-queue-head-lock-post)  => https://docs.apify.com/api/v2/request-queue-head-lock-post
  defp absolute_links(docstring) do
    docstring
    |> String.replace("](#/introduction/", "](#{@docs_url}/api/v2#")
    |> String.replace("](#/", "](#{@docs_url}/api/v2/")
    |> String.replace("](/", "](#{@docs_url}/")
  end

  @impl OpenAPI.Processor
  def schema_module_and_type(state, %Schema{} = schema) do
    case OpenAPI.Processor.schema_module_and_type(state, schema) do
      {nil, type} -> {nil, type}
      {module, type} -> {schema_module(module), type}
    end
  end

  # Component schemas go under `Schemas`. Schemas nested in a field inherit their
  # parent's module, which already has the prefix, and inline request/response
  # schemas belong to their operation module under `API`.
  defp schema_module(module) do
    case Module.split(module) do
      [root | _rest] when root in ["Schemas", "API"] -> module
      _other -> Module.concat(Schemas, module)
    end
  end

  #
  # Naming
  #

  defp name(state, operation_spec) do
    method = method(operation_spec)
    path = operation_spec."$oag_path"

    {segments, function} =
      case Map.fetch(@overrides, {method, path}) do
        {:ok, name} -> name
        :error -> derive_name(tree(state), method, path)
      end

    {segments, ensure_not_reserved(function, method, path)}
  end

  defp derive_name(tree, method, path) do
    nodes = nodes(path)
    node = List.last(nodes)

    module_segments =
      nodes
      |> Enum.with_index()
      |> Enum.reject(fn {node, index} ->
        List.last(node) == :param or
          (node == List.last(nodes) and index > 0 and not resource?(tree, node))
      end)
      |> Enum.map(fn {node, _index} -> module_segment(node) end)

    function =
      cond do
        List.last(node) == :param -> item_function(method)
        resource?(tree, node) and collection?(tree, node) -> collection_function(method)
        resource?(tree, node) -> item_function(method)
        true -> node |> List.last() |> Naming.snake() |> String.to_atom()
      end

    {module_segments, function}
  end

  defp module_segment([segment]),
    do: Map.get_lazy(@top_level_modules, segment, fn -> Naming.camel(segment) end)

  defp module_segment(node), do: node |> List.last() |> Naming.camel()

  defp item_function(:get), do: :get
  defp item_function(:post), do: :create
  defp item_function(:put), do: :update
  defp item_function(:patch), do: :update
  defp item_function(:delete), do: :delete
  defp item_function(:head), do: :head

  defp collection_function(:get), do: :list
  defp collection_function(:delete), do: :delete_all
  defp collection_function(method), do: item_function(method)

  defp resource?(tree, node) do
    length(node) == 1 or collection?(tree, node) or
      MapSet.size(children(tree, node)) > 0 or MapSet.size(methods(tree, node)) > 1
  end

  defp collection?(tree, node) do
    segment = List.last(node)

    MapSet.member?(children(tree, node), :param) or
      (String.ends_with?(segment, "s") and segment not in @singular and
         MapSet.member?(methods(tree, node), :get))
  end

  defp children(tree, node), do: Map.get(tree.children, node, MapSet.new())
  defp methods(tree, node), do: Map.get(tree.methods, node, MapSet.new())

  # Every prefix of the path, with path parameters replaced by `:param`:
  # "/v2/actors/{actorId}/runs" => [["actors"], ["actors", :param], ["actors", :param, "runs"]]
  defp nodes(path) do
    path
    |> String.split("/", trim: true)
    |> Enum.drop(1)
    |> Enum.map(fn
      "{" <> _rest -> :param
      segment -> segment
    end)
    |> Enum.scan([], &(&2 ++ [&1]))
  end

  # Methods per path node and child segments per node, over all operations that
  # are generated. Recomputed per call; the spec is small enough.
  defp tree(state) do
    operations =
      for {path, %PathItem{} = item} <- state.spec.paths,
          method <- @methods,
          operation_spec = Map.get(item, method),
          operation_spec != nil,
          not ignore_operation?(state, operation_spec),
          do: {path, method}

    Enum.reduce(operations, %{methods: %{}, children: %{}}, fn {path, method}, tree ->
      nodes = nodes(path)
      tree = put_in_set(tree, :methods, List.last(nodes), method)

      nodes
      |> Enum.chunk_every(2, 1, :discard)
      |> Enum.reduce(tree, fn [parent, child], tree ->
        put_in_set(tree, :children, parent, List.last(child))
      end)
    end)
  end

  defp put_in_set(tree, key, node, value) do
    update_in(tree, [key, Access.key(node, MapSet.new())], &MapSet.put(&1, value))
  end

  defp method(%OperationSpec{"$oag_path_method": method}) do
    method |> to_string() |> String.downcase() |> String.to_existing_atom()
  end

  defp alias_operation?(%OperationSpec{summary: summary}) when is_binary(summary) do
    summary |> String.trim() |> String.ends_with?(["(POST)", "(GET)"])
  end

  defp alias_operation?(_operation_spec), do: false

  defp ensure_not_reserved(function, method, path) when function in @reserved_words do
    raise ArgumentError,
          "#{method} #{path} would generate `def #{function}`, a reserved word. " <>
            "Add it to @overrides in #{inspect(__MODULE__)}."
  end

  defp ensure_not_reserved(function, _method, _path), do: function
end
