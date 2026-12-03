defmodule ApifyClient.API.KeyValueStores.Keys do
  @moduledoc """
  Provides API endpoint related to api/key value stores/keys
  """

  @default_client ApifyClient.Client

  @doc """
  Get list of key-value store keys

  Returns a list of objects describing keys of a given key-value store, as
  well as some information about the values (e.g. size).

  This endpoint is paginated using `exclusiveStartKey` and `limit` parameters
  - see [Pagination](https://docs.apify.com/api/v2#using-key) for more details.

  ## Options

    * `exclusive_start_key`: All keys up to this one (including) are skipped from the result.
    * `limit`: Number of keys to be returned.
    * `collection`: Limit the results to keys that belong to a specific collection from the key-value store schema. The key-value store need to have a schema defined for this parameter to work.
    * `prefix`: Limit the results to keys that start with a specific prefix.
    * `signature`: Signature used for the access.

  """
  @spec list(store_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.ListOfKeysResponse.t()} | {:error, ApifyClient.Error.t()}
  def list(store_id, opts \\ []) do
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
      args: [store_id: store_id],
      call: {ApifyClient.API.KeyValueStores.Keys, :list},
      url:
        "/v2/key-value-stores/#{URI.encode(to_string(store_id), &URI.char_unreserved?/1)}/keys",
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
