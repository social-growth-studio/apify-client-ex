defmodule ApifyClient.Config do
  @moduledoc """
  Configuration for the Apify API client.

  Every API function accepts a prebuilt configuration as
  `config: %ApifyClient.Config{}`, or the options of `new/1` directly
  (`token: ...`). See `ApifyClient.Client` for how they are combined.
  """

  @type t :: %__MODULE__{
          token: String.t() | nil,
          base_url: String.t(),
          public_base_url: String.t(),
          max_retries: non_neg_integer(),
          min_delay_between_retries_ms: non_neg_integer(),
          timeout_ms: non_neg_integer(),
          user_agent_suffix: String.t() | nil,
          json_library: module()
        }

  @enforce_keys [
    :base_url,
    :public_base_url,
    :max_retries,
    :min_delay_between_retries_ms,
    :timeout_ms,
    :json_library
  ]
  defstruct [
    :token,
    :base_url,
    :public_base_url,
    :max_retries,
    :min_delay_between_retries_ms,
    :timeout_ms,
    :user_agent_suffix,
    :json_library
  ]

  @default_base_url "https://api.apify.com"
  @default_timeout_ms 360_000
  @default_max_retries 8
  @default_min_delay_between_retries_ms 500

  @config_keys [
    :token,
    :base_url,
    :public_base_url,
    :max_retries,
    :min_delay_between_retries_ms,
    :timeout_ms,
    :user_agent_suffix,
    :json_library
  ]

  @doc """
  Creates a configuration.

  The configuration is not read from the application environment (see
  [the Elixir library guidelines](https://hexdocs.pm/elixir/design-anti-patterns.html#using-application-configuration-for-libraries)).
  Build it in your application, from your own configuration, and pass it to the
  calls as `config:`:

      defmodule MyApp.Apify do
        def config do
          ApifyClient.Config.new(token: Application.fetch_env!(:my_app, :apify_token))
        end
      end

      ApifyClient.Actors.call("apify/web-scraper", input, config: MyApp.Apify.config())

  ## Options

    * `:token` - Apify API token. Without one, requests are sent unauthenticated,
      which works only for public endpoints (the Store, public Actors). The
      token is never read from the environment; pass
      `token: System.fetch_env!("APIFY_TOKEN")` to use the environment variable.
    * `:base_url` - base URL of the API (default: `"https://api.apify.com"`)
    * `:public_base_url` - public base URL of the API (default: `:base_url`)
    * `:max_retries` - retries for rate limits, server and network errors (default: 8)
    * `:min_delay_between_retries_ms` - delay before the first retry; doubles with
      every retry (default: 500)
    * `:timeout_ms` - receive timeout per request (default: 360_000)
    * `:user_agent_suffix` - appended to the `User-Agent` header
    * `:json_library` - `ApifyClient.JSON` adapter (default:
      `config :apify_client, :json_library`, then `ApifyClient.JSON.Native`)
  """
  @spec new(keyword()) :: t()
  def new(opts \\ []) do
    base_url = opts[:base_url] || @default_base_url
    public_base_url = opts[:public_base_url] || base_url

    %__MODULE__{
      token: opts[:token],
      base_url: normalize_base_url(base_url),
      public_base_url: normalize_base_url(public_base_url),
      max_retries: opts[:max_retries] || @default_max_retries,
      min_delay_between_retries_ms:
        opts[:min_delay_between_retries_ms] || @default_min_delay_between_retries_ms,
      timeout_ms: opts[:timeout_ms] || @default_timeout_ms,
      user_agent_suffix: opts[:user_agent_suffix],
      json_library: opts[:json_library] || ApifyClient.JSON.default_adapter()
    }
  end

  @doc false
  @spec keys() :: [atom()]
  def keys, do: @config_keys

  @doc """
  Returns the versioned base URL for API calls.
  """
  @spec api_url(t()) :: String.t()
  def api_url(%__MODULE__{base_url: base_url}) do
    "#{base_url}/v2"
  end

  @doc """
  Returns the versioned public base URL.
  """
  @spec public_api_url(t()) :: String.t()
  def public_api_url(%__MODULE__{public_base_url: public_base_url}) do
    "#{public_base_url}/v2"
  end

  defp normalize_base_url(url) do
    String.trim_trailing(url, "/")
  end
end
