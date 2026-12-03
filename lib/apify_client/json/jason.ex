if Code.ensure_loaded?(Jason) do
  defmodule ApifyClient.JSON.Jason do
    @moduledoc """
    `ApifyClient.JSON` adapter for [Jason](https://hex.pm/packages/jason).

    Only available when `:jason` is a dependency of your application. Enable it with:

        config :apify_client, :json_library, ApifyClient.JSON.Jason
    """

    @behaviour ApifyClient.JSON

    @impl ApifyClient.JSON
    def encode_to_iodata!(term), do: Jason.encode_to_iodata!(term)

    @impl ApifyClient.JSON
    def decode(binary), do: Jason.decode(binary)
  end
end
