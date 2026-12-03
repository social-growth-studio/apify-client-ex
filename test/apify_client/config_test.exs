defmodule ApifyClient.ConfigTest do
  # Changes the application and OS environment.
  use ExUnit.Case, async: false

  alias ApifyClient.Client
  alias ApifyClient.Config

  setup do
    env = Application.get_all_env(:apify_client)
    os_token = System.get_env("APIFY_TOKEN")
    System.delete_env("APIFY_TOKEN")

    on_exit(fn ->
      for {key, _value} <- Application.get_all_env(:apify_client),
          do: Application.delete_env(:apify_client, key)

      for {key, value} <- env, do: Application.put_env(:apify_client, key, value)

      if os_token,
        do: System.put_env("APIFY_TOKEN", os_token),
        else: System.delete_env("APIFY_TOKEN")
    end)
  end

  test "defaults" do
    config = Config.new()

    assert config.token == nil
    assert config.base_url == "https://api.apify.com"
    assert config.public_base_url == "https://api.apify.com"
    assert config.timeout_ms == 360_000
    assert config.max_retries == 8
    assert config.min_delay_between_retries_ms == 500
    assert config.json_library == ApifyClient.JSON.Native
  end

  test "never reads the token from APIFY_TOKEN" do
    System.put_env("APIFY_TOKEN", "from-os")

    assert Config.new().token == nil
    assert Config.new(token: "from-opts").token == "from-opts"
  end

  test "ignores connection settings in the application environment" do
    Application.put_env(:apify_client, :token, "from-app")
    Application.put_env(:apify_client, :max_retries, 2)

    assert %Config{token: nil, max_retries: 8} = Config.new()
  end

  test "reads the JSON library from the application environment" do
    Application.put_env(:apify_client, :json_library, ApifyClient.JSON.Jason)
    assert Config.new().json_library == ApifyClient.JSON.Jason
  end

  test "normalizes base URLs" do
    config = Config.new(base_url: "https://example.com/")

    assert config.base_url == "https://example.com"
    assert config.public_base_url == "https://example.com"
    assert Config.api_url(config) == "https://example.com/v2"
  end

  test "Client.config/1 applies options over :config" do
    base = Config.new(token: "base", timeout_ms: 1000)

    assert %Config{token: "base", timeout_ms: 1000} = Client.config(config: base)
    assert %Config{token: "other", timeout_ms: 1000} = Client.config(config: base, token: "other")
    assert %Config{token: "plain"} = Client.config(token: "plain")
  end
end
