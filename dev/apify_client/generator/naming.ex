defmodule ApifyClient.Generator.Naming do
  @moduledoc """
  Naming rules shared by the generator plugins.

  The Apify API uses `camelCase` for fields and parameters, `kebab-case` for path
  segments and a few `UPPER_SNAKE` keys (usage services, run status counts). The
  generated client uses `snake_case` everywhere and keeps the original names only
  where they go over the wire.

  > #### Generation-time only {: .neutral}
  >
  > Runs under `mix apify.gen` only; lives in `dev/` because the plugins depend on
  > the dev-only `:oapi_generator`.
  """

  @doc """
  Converts an API name to `snake_case`.

      iex> snake("defaultDatasetId")
      "default_dataset_id"
      iex> snake("isPPEPlatformUsagePaidByUser")
      "is_ppe_platform_usage_paid_by_user"
      iex> snake("publicActorRunStats30Days")
      "public_actor_run_stats30_days"
      iex> snake("TIMED-OUT")
      "timed_out"
      iex> snake("_id")
      "_id"
  """
  @spec snake(String.t()) :: String.t()
  def snake(name) do
    name
    |> String.replace(~r/([A-Z]+)([A-Z][a-z])/, "\\1_\\2")
    |> String.replace(~r/([a-z\d])([A-Z])/, "\\1_\\2")
    |> String.replace(~r/[^A-Za-z0-9_]+/, "_")
    |> String.downcase()
  end

  @doc """
  Converts a path segment to a module name segment.

      iex> camel("key-value-stores")
      "KeyValueStores"
  """
  @spec camel(String.t()) :: String.t()
  def camel(segment), do: segment |> snake() |> Macro.camelize()

  @doc """
  Maps each name to its `snake_case` form, raising if two names collide.
  """
  @spec snake_map([String.t()], String.t()) :: %{String.t() => String.t()}
  def snake_map(names, context) do
    mapping = Map.new(names, &{&1, snake(&1)})

    mapping
    |> Enum.group_by(fn {_name, snake} -> snake end, fn {name, _snake} -> name end)
    |> Enum.find(fn {_snake, names} -> length(names) > 1 end)
    |> case do
      nil ->
        mapping

      {snake, names} ->
        raise ArgumentError,
              "#{context}: #{inspect(names)} all map to #{inspect(snake)} in snake_case"
    end
  end
end
