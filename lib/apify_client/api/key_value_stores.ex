defmodule ApifyClient.API.KeyValueStores do
  @moduledoc """
  Provides API endpoints related to api/key value stores
  """

  @default_client ApifyClient.Client

  @doc """
  Create key-value store

  Creates a key-value store and returns its object. The response is the same
  object as returned by the [Get key-value store](https://docs.apify.com/api/v2/key-value-store-get)
  endpoint.

  Keep in mind that data stored under unnamed store follows [data retention
  period](https://docs.apify.com/platform/storage#data-retention).

  It creates a store with the given name if the parameter name is used.
  If there is another store with the same name, the endpoint does not create a
  new one and returns the existing object instead.

  ## Options

    * `name`: Custom unique name to easily identify the store in the future.

  """
  @spec create(opts :: keyword) ::
          {:ok, ApifyClient.Schemas.KeyValueStoreResponse.t()} | {:error, ApifyClient.Error.t()}
  def create(opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [name: "name"], Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [],
      call: {ApifyClient.API.KeyValueStores, :create},
      url: "/v2/key-value-stores",
      method: :post,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.KeyValueStoreResponse, :t}},
        {201, {ApifyClient.Schemas.KeyValueStoreResponse, :t}},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
        {401, {ApifyClient.Schemas.ErrorResponse, :t}},
        {403, {ApifyClient.Schemas.ErrorResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Delete key-value store

  Deletes a key-value store.
  """
  @spec delete(store_id :: String.t(), opts :: keyword) :: :ok | {:error, ApifyClient.Error.t()}
  def delete(store_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [store_id: store_id],
      call: {ApifyClient.API.KeyValueStores, :delete},
      url: "/v2/key-value-stores/#{URI.encode(to_string(store_id), &URI.char_unreserved?/1)}",
      method: :delete,
      response: [
        {204, :null},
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

  @doc """
  Get key-value store

  Gets an object that contains all the details about a specific key-value
  store.

  """
  @spec get(store_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.KeyValueStoreResponse.t()} | {:error, ApifyClient.Error.t()}
  def get(store_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [store_id: store_id],
      call: {ApifyClient.API.KeyValueStores, :get},
      url: "/v2/key-value-stores/#{URI.encode(to_string(store_id), &URI.char_unreserved?/1)}",
      method: :get,
      response: [
        {200, {ApifyClient.Schemas.KeyValueStoreResponse, :t}},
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

  @doc """
  Get list of key-value stores

  Gets the list of key-value stores owned by the user.

  The response is a list of objects, where each objects contains a basic
  information about a single key-value store.

  The endpoint supports pagination using the `limit` and `offset` parameters
  and it will not return more than 1000 array elements.

  By default, the records are sorted by the `createdAt` field in ascending
  order, therefore you can use pagination to incrementally fetch all key-value stores
  while new ones are still being created. To sort the records in descending order, use
  the `desc=1` parameter.

  ## Options

    * `offset`: Number of items that should be skipped at the start. The default value is `0`.
      
    * `limit`: Maximum number of items to return. The default value as well as the maximum is `1000`.
      
    * `desc`: If `true` or `1` then the objects are sorted by the `createdAt` field in
      descending order. By default, they are sorted in ascending order.
      
    * `unnamed`: If `true` or `1` then all the storages are returned. By default, only
      named storages are returned.
      
    * `ownership`: Filter by ownership. If this parameter is omitted, all accessible key-value stores are returned.
      
      - `ownedByMe`: Return only key-value stores owned by the user.
      - `sharedWithMe`: Return only key-value stores shared with the user by other users.
      

  """
  @spec list(opts :: keyword) ::
          {:ok, ApifyClient.Schemas.ListOfKeyValueStoresResponse.t()}
          | {:error, ApifyClient.Error.t()}
  def list(opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [
            desc: "desc",
            limit: "limit",
            offset: "offset",
            ownership: "ownership",
            unnamed: "unnamed"
          ],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [],
      call: {ApifyClient.API.KeyValueStores, :list},
      url: "/v2/key-value-stores",
      method: :get,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.ListOfKeyValueStoresResponse, :t}},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
        {401, {ApifyClient.Schemas.ErrorResponse, :t}},
        {403, {ApifyClient.Schemas.ErrorResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Update key-value store

  Updates a key-value store's name and general resource access level using a value specified by a JSON object
  passed in the PUT payload.

  The response is the updated key-value store object, as returned by the [Get key-value store](https://docs.apify.com/api/v2/key-value-store-get) API endpoint.

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec update(
          store_id :: String.t(),
          body :: ApifyClient.Schemas.UpdateKeyValueStoreRequest.t(),
          opts :: keyword
        ) ::
          {:ok, ApifyClient.Schemas.KeyValueStoreResponse.t()} | {:error, ApifyClient.Error.t()}
  def update(store_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [store_id: store_id, body: body],
      call: {ApifyClient.API.KeyValueStores, :update},
      url: "/v2/key-value-stores/#{URI.encode(to_string(store_id), &URI.char_unreserved?/1)}",
      body: body,
      method: :put,
      request: [{"application/json", {ApifyClient.Schemas.UpdateKeyValueStoreRequest, :t}}],
      response: [
        {200, {ApifyClient.Schemas.KeyValueStoreResponse, :t}},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
        {401, {ApifyClient.Schemas.ErrorResponse, :t}},
        {403, {ApifyClient.Schemas.ErrorResponse, :t}},
        {404, {ApifyClient.Schemas.ErrorResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {413, {ApifyClient.Schemas.ErrorResponse, :t}},
        {415, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end
end
