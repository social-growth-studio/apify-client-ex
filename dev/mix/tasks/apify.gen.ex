defmodule Mix.Tasks.Apify.Gen do
  @shortdoc "Generates the API client from openapi/apify.json"

  @moduledoc """
  Generates the operation and schema modules from the committed OpenAPI description.

      mix apify.gen

  Runs `oapi_generator` with the `:apify` profile (see `config/dev.exs`) on
  `openapi/apify.json` and formats the result. The output directories are deleted
  first, so operations and schemas that left the description disappear as well:

    * `lib/apify_client/api/` - one module per resource, `ApifyClient.API.*`
    * `lib/apify_client/schemas/` - one struct per schema, `ApifyClient.Schemas.*`

  Never edit those directories by hand; change the generator plugins in
  `dev/apify_client/generator/` and regenerate.

  To refresh the description itself, run `mix apify.spec.update` first.
  """

  use Mix.Task

  alias ApifyClient.Generator.Spec

  @generated_dirs ["lib/apify_client/api", "lib/apify_client/schemas"]

  @impl Mix.Task
  def run(_args) do
    unless File.exists?(Spec.path()) do
      Mix.raise("#{Spec.path()} is missing. Run `mix apify.spec.update` to download it.")
    end

    Enum.each(@generated_dirs, &File.rm_rf!/1)

    Mix.Task.run("api.gen", ["apify", Spec.path()])
    Mix.Task.run("format", Enum.map(@generated_dirs, &Path.join(&1, "**/*.ex")))

    Mix.shell().info("""

    Generated #{count_files()} modules from #{Spec.path()} \
    (#{Spec.summary(JSON.decode!(File.read!(Spec.path())))})\
    """)
  end

  defp count_files do
    @generated_dirs
    |> Enum.flat_map(&Path.wildcard(Path.join(&1, "**/*.ex")))
    |> length()
  end
end
