defmodule ApifyClient.API.RequestQueues do
  @moduledoc """
  Provides API endpoints related to api/request queues
  """

  @default_client ApifyClient.Client

  @doc """
  Create request queue

  Creates a request queue and returns its object.
  Keep in mind that requests stored under unnamed queue follows [data
  retention period](https://docs.apify.com/platform/storage#data-retention).

  It creates a queue of given name if the parameter name is used. If a queue
  with the given name already exists then the endpoint returns
  its object.

  ## Options

    * `name`: Custom unique name to easily identify the queue in the future.

  """
  @spec create(opts :: keyword) ::
          {:ok, ApifyClient.Schemas.RequestQueueResponse.t()} | {:error, ApifyClient.Error.t()}
  def create(opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [name: "name"], Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [],
      call: {ApifyClient.API.RequestQueues, :create},
      url: "/v2/request-queues",
      method: :post,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.RequestQueueResponse, :t}},
        {201, {ApifyClient.Schemas.RequestQueueResponse, :t}},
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
  Delete request queue

  Deletes given queue.
  """
  @spec delete(queue_id :: String.t(), opts :: keyword) :: :ok | {:error, ApifyClient.Error.t()}
  def delete(queue_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [queue_id: queue_id],
      call: {ApifyClient.API.RequestQueues, :delete},
      url: "/v2/request-queues/#{URI.encode(to_string(queue_id), &URI.char_unreserved?/1)}",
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
  Get request queue

  Returns queue object for given queue ID.
  """
  @spec get(queue_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.RequestQueueResponse.t()} | {:error, ApifyClient.Error.t()}
  def get(queue_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [queue_id: queue_id],
      call: {ApifyClient.API.RequestQueues, :get},
      url: "/v2/request-queues/#{URI.encode(to_string(queue_id), &URI.char_unreserved?/1)}",
      method: :get,
      response: [
        {200, {ApifyClient.Schemas.RequestQueueResponse, :t}},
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
  Get list of request queues

  Lists all of a user's request queues. The response is a JSON array of
  objects, where each object
  contains basic information about one queue.

  By default, the objects are sorted by the `createdAt` field in ascending order,
  therefore you can use pagination to incrementally fetch all queues while new
  ones are still being created. To sort them in descending order, use `desc=1`
  parameter. The endpoint supports pagination using `limit` and `offset`
  parameters and it will not return more than 1000
  array elements.

  ## Options

    * `offset`: Number of items that should be skipped at the start. The default value is `0`.
      
    * `limit`: Maximum number of items to return. The default value as well as the maximum is `1000`.
      
    * `desc`: If `true` or `1` then the objects are sorted by the `createdAt` field in
      descending order. By default, they are sorted in ascending order.
      
    * `unnamed`: If `true` or `1` then all the storages are returned. By default, only
      named storages are returned.
      
    * `ownership`: Filter by ownership. If this parameter is omitted, all accessible request queues are returned.
      
      - `ownedByMe`: Return only request queues owned by the user.
      - `sharedWithMe`: Return only request queues shared with the user by other users.
      

  """
  @spec list(opts :: keyword) ::
          {:ok, ApifyClient.Schemas.ListOfRequestQueuesResponse.t()}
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
      call: {ApifyClient.API.RequestQueues, :list},
      url: "/v2/request-queues",
      method: :get,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.ListOfRequestQueuesResponse, :t}},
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
  Update request queue

  Updates a request queue's name and general resource access level using a value specified by a JSON object
  passed in the PUT payload.

  The response is the updated request queue object, as returned by the
  [Get request queue](https://docs.apify.com/api/v2/request-queue-get) API endpoint.

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec update(queue_id :: String.t(), body :: map, opts :: keyword) ::
          {:ok, ApifyClient.Schemas.RequestQueueResponse.t()} | {:error, ApifyClient.Error.t()}
  def update(queue_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [queue_id: queue_id, body: body],
      call: {ApifyClient.API.RequestQueues, :update},
      url: "/v2/request-queues/#{URI.encode(to_string(queue_id), &URI.char_unreserved?/1)}",
      body: body,
      method: :put,
      request: [{"application/json", :map}],
      response: [
        {200, {ApifyClient.Schemas.RequestQueueResponse, :t}},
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
