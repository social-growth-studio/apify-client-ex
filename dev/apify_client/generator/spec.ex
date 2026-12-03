defmodule ApifyClient.Generator.Spec do
  @moduledoc """
  Location and sanity checks for the committed Apify OpenAPI description.

  > #### Generation-time only {: .neutral}
  >
  > Used by the `apify.*` Mix tasks; lives in `dev/`.
  """

  @path "openapi/apify.json"
  @default_url "https://docs.apify.com/api/openapi.json"

  @doc "Path of the committed description, relative to the project root."
  @spec path() :: String.t()
  def path, do: @path

  @doc "Where `mix apify.spec.update` downloads the description from."
  @spec default_url() :: String.t()
  def default_url, do: @default_url

  @doc """
  Decodes a description and checks it looks like an OpenAPI document.
  """
  @spec validate!(binary()) :: map()
  def validate!(body) do
    case JSON.decode(body) do
      {:ok, %{"openapi" => "3." <> _, "info" => %{}, "paths" => paths} = spec}
      when map_size(paths) > 0 ->
        spec

      {:ok, _other} ->
        Mix.raise("The downloaded file is not an OpenAPI 3 description")

      {:error, reason} ->
        Mix.raise("The downloaded file is not valid JSON: #{inspect(reason)}")
    end
  end

  @doc """
  The `info.version` of the committed description, or `nil` when there is none.
  """
  @spec read_version() :: String.t() | nil
  def read_version do
    with {:ok, body} <- File.read(@path),
         {:ok, %{"info" => %{"version" => version}}} <- JSON.decode(body) do
      version
    else
      _other -> nil
    end
  end

  @doc "One-line summary of a description: version, operation and schema counts."
  @spec summary(map()) :: String.t()
  def summary(spec) do
    operations =
      for {_path, item} <- spec["paths"],
          {method, _operation} <- item,
          method in ~w(get put post delete patch head),
          reduce: 0,
          do: (count -> count + 1)

    schemas = spec |> get_in(["components", "schemas"]) |> Kernel.||(%{}) |> map_size()

    "OpenAPI #{spec["openapi"]}, version #{get_in(spec, ["info", "version"])}, " <>
      "#{operations} operations, #{schemas} schemas"
  end
end
