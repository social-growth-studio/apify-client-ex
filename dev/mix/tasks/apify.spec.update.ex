defmodule Mix.Tasks.Apify.Spec.Update do
  @shortdoc "Downloads the Apify OpenAPI description"

  @moduledoc """
  Downloads the Apify OpenAPI description to `openapi/apify.json`.

      mix apify.spec.update
      mix apify.spec.update --url https://docs.apify.com/api/openapi.json

  The file is stored byte for byte as served, so a refresh shows up as a readable
  diff. Run `mix apify.gen` afterwards to regenerate the client.

  ## Options

    * `--url` - where to download the description from
      (default: `#{ApifyClient.Generator.Spec.default_url()}`)
  """

  use Mix.Task

  alias ApifyClient.Generator.Spec

  @impl Mix.Task
  def run(args) do
    {opts, _args} = OptionParser.parse!(args, strict: [url: :string])
    url = Keyword.get(opts, :url, Spec.default_url())

    {:ok, _apps} = Application.ensure_all_started(:req)

    Mix.shell().info("Downloading #{url}")

    body =
      case Req.get(url, decode_body: false, retry: :transient) do
        {:ok, %Req.Response{status: 200, body: body}} ->
          body

        {:ok, %Req.Response{status: status}} ->
          Mix.raise("Downloading #{url} failed with HTTP #{status}")

        {:error, exception} ->
          Mix.raise("Downloading #{url} failed: #{Exception.message(exception)}")
      end

    spec = Spec.validate!(body)
    previous = Spec.read_version()

    File.mkdir_p!(Path.dirname(Spec.path()))
    File.write!(Spec.path(), body)

    Mix.shell().info("""
    * writing #{Spec.path()}
      #{Spec.summary(spec)}#{if previous, do: " (was #{previous})"}

    Run `mix apify.gen` to regenerate the client.\
    """)
  end
end
