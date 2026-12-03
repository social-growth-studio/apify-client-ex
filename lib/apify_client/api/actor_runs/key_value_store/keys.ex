defmodule ApifyClient.API.ActorRuns.KeyValueStore.Keys do
  @moduledoc """
  Provides API endpoint related to api/actor runs/key value store/keys
  """

  @default_client ApifyClient.Client

  @doc """
  Get list of keys in the default key-value store of an Actor run

  Returns a list of keys for the default key-value store of the Actor run.

  This endpoint is a shortcut for getting the run's `defaultKeyValueStoreId` and then using the
  [Get list of key-value store keys](https://docs.apify.com/api/v2/key-value-store-keys-get) endpoint.

  ## Options

    * `exclusive_start_key`: All keys up to this one (including) are skipped from the result.
    * `limit`: Number of keys to be returned.
    * `collection`: Limit the results to keys that belong to a specific collection from the key-value store schema. The key-value store need to have a schema defined for this parameter to work.
    * `prefix`: Limit the results to keys that start with a specific prefix.
    * `signature`: Signature used for the access.

  """
  @spec list(run_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.ListOfKeysResponse.t()} | {:error, ApifyClient.Error.t()}
  def list(run_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [
            collection: "collection",
            exclusive_start_key: "exclusiveStartKey",
            limit: "limit",
            prefix: "prefix",
            signature: "signature"
          ],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [run_id: run_id],
      call: {ApifyClient.API.ActorRuns.KeyValueStore.Keys, :list},
      url:
        "/v2/actor-runs/#{URI.encode(to_string(run_id), &URI.char_unreserved?/1)}/key-value-store/keys",
      method: :get,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.ListOfKeysResponse, :t}},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
        {401, {ApifyClient.Schemas.ErrorResponse, :t}},
        {403, {ApifyClient.Schemas.ErrorResponse, :t}},
        {404, {ApifyClient.Schemas.ErrorResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end
end
