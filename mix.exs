defmodule ApifyClient.MixProject do
  use Mix.Project

  @version "0.1.0"
  @source_url "https://github.com/Makesesama/apify-client-ex"

  def project do
    [
      app: :apify_client,
      version: @version,
      elixir: "~> 1.18",
      start_permanent: Mix.env() == :prod,
      elixirc_paths: elixirc_paths(Mix.env()),
      deps: deps(),
      docs: docs(),
      package: package(),
      description: description(),
      dialyzer: [
        plt_file: {:no_warn, "priv/plts/dialyzer.plt"},
        # The generator plugins and Mix tasks in dev/ (dev env only).
        plt_add_apps: [:mix, :oapi_generator]
      ],
      test_coverage: [tool: ExCoveralls]
    ]
  end

  # `dev/` holds the code generator plugins and the `apify.*` Mix tasks. They
  # depend on the dev-only :oapi_generator and are never shipped.
  defp elixirc_paths(:dev), do: ["lib", "dev"]
  defp elixirc_paths(_env), do: ["lib"]

  def cli do
    [
      preferred_envs: [
        coveralls: :test,
        "coveralls.detail": :test,
        "coveralls.post": :test,
        "coveralls.html": :test,
        "coveralls.github": :test
      ]
    ]
  end

  def application do
    [
      extra_applications: [:logger]
    ]
  end

  defp deps do
    [
      {:req, "~> 0.7"},
      {:telemetry, "~> 1.0"},
      {:nimble_options, "~> 1.1"},
      {:jason, "~> 1.4", optional: true},

      # Dev/test dependencies

      # Generates lib/apify_client/{api,schemas} from openapi/apify.json
      # (`mix apify.gen`). The output is committed, so nothing needs it at runtime.
      {:oapi_generator, "~> 0.4.0", only: :dev, runtime: false},
      {:ex_doc, "~> 0.31", only: :dev, runtime: false},
      {:dialyxir, "~> 1.4", only: [:dev], runtime: false},
      {:credo, "~> 1.7", only: [:dev, :test], runtime: false},
      {:excoveralls, "~> 0.18", only: :test},
      {:bypass, "~> 2.1", only: :test},
      {:reqord, "~> 0.3", only: :test}
    ]
  end

  defp description do
    "Unofficial Elixir client library for the Apify API"
  end

  defp package do
    [
      licenses: ["Apache-2.0"],
      links: %{
        "GitHub" => @source_url,
        "Apify" => "https://apify.com",
        "API Documentation" => "https://docs.apify.com/api/v2"
      },
      maintainers: ["Makesesama"],
      files: ~w(lib .formatter.exs mix.exs README.md LICENSE CHANGELOG.md)
    ]
  end

  defp docs do
    [
      main: "readme",
      source_url: @source_url,
      source_ref: "v#{@version}",
      extras: ["README.md", "CHANGELOG.md"],
      groups_for_modules: [
        Core: [
          ApifyClient,
          ApifyClient.Client,
          ApifyClient.Config,
          ApifyClient.HTTPClient
        ],
        JSON: [
          ApifyClient.JSON,
          ApifyClient.JSON.Native,
          ApifyClient.JSON.Jason
        ],
        Resources: [
          ApifyClient.Actor,
          ApifyClient.Dataset,
          ApifyClient.KeyValueStore,
          ApifyClient.RequestQueue,
          ApifyClient.Run,
          ApifyClient.Build,
          ApifyClient.Task,
          ApifyClient.Schedule,
          ApifyClient.Webhook,
          ApifyClient.User
        ],
        Base: [
          ApifyClient.ResourceClient,
          ApifyClient.ResourceCollectionClient
        ],
        Errors: [
          ApifyClient.Error
        ],
        "Generated API": ~r/^ApifyClient\.API\./,
        "Generated Schemas": ~r/^ApifyClient\.Schemas\./
      ],
      nest_modules_by_prefix: [ApifyClient.API, ApifyClient.Schemas]
    ]
  end
end
