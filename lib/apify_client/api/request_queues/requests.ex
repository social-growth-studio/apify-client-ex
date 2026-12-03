defmodule ApifyClient.API.RequestQueues.Requests do
  @moduledoc """
  Provides API endpoints related to api/request queues/requests
  """

  @default_client ApifyClient.Client

  @doc """
  Add request to request queue

  Adds request to the queue. Response contains ID of the request and info if
  request was already present in the queue or handled.

  If request with same `uniqueKey` was already present in the queue then
  returns an ID of existing request.

  ## Options

    * `client_key`: A unique identifier of the client accessing the request queue. It must
      be a string between 1 and 32 characters long. This identifier is used to
      determine whether the queue was accessed by multiple clients. If
      `clientKey` is not provided,
      the system considers this API call to come from a new client. For
      details, see the `hadMultipleClients` field returned by the [Get request queue head](https://docs.apify.com/api/v2/request-queue-head-get) endpoint.
      
    * `forefront`: Determines if request should be added to the head of the queue or to the
      end. Default value is `false` (end of queue).
      

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec create(
          queue_id :: String.t(),
          body :: ApifyClient.Schemas.RequestWithoutId.t(),
          opts :: keyword
        ) :: {:ok, ApifyClient.Schemas.AddRequestResponse.t()} | {:error, ApifyClient.Error.t()}
  def create(queue_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [client_key: "clientKey", forefront: "forefront"],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [queue_id: queue_id, body: body],
      call: {ApifyClient.API.RequestQueues.Requests, :create},
      url:
        "/v2/request-queues/#{URI.encode(to_string(queue_id), &URI.char_unreserved?/1)}/requests",
      body: body,
      method: :post,
      query: query,
      request: [{"application/json", {ApifyClient.Schemas.RequestWithoutId, :t}}],
      response: [
        {201, {ApifyClient.Schemas.AddRequestResponse, :t}},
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

  @doc """
  Delete request from request queue

  Deletes given request from queue.

  ## Options

    * `client_key`: A unique identifier of the client accessing the request queue. It must
      be a string between 1 and 32 characters long. This identifier is used to
      determine whether the queue was accessed by multiple clients. If
      `clientKey` is not provided,
      the system considers this API call to come from a new client. For
      details, see the `hadMultipleClients` field returned by the [Get request queue head](https://docs.apify.com/api/v2/request-queue-head-get) endpoint.
      

  """
  @spec delete(queue_id :: String.t(), request_id :: String.t(), opts :: keyword) ::
          :ok | {:error, ApifyClient.Error.t()}
  def delete(queue_id, request_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [client_key: "clientKey"], Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [queue_id: queue_id, request_id: request_id],
      call: {ApifyClient.API.RequestQueues.Requests, :delete},
      url:
        "/v2/request-queues/#{URI.encode(to_string(queue_id), &URI.char_unreserved?/1)}/requests/#{URI.encode(to_string(request_id), &URI.char_unreserved?/1)}",
      method: :delete,
      query: query,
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
  Get request from request queue

  Returns request from queue.
  """
  @spec get(queue_id :: String.t(), request_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.RequestResponse.t()} | {:error, ApifyClient.Error.t()}
  def get(queue_id, request_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [queue_id: queue_id, request_id: request_id],
      call: {ApifyClient.API.RequestQueues.Requests, :get},
      url:
        "/v2/request-queues/#{URI.encode(to_string(queue_id), &URI.char_unreserved?/1)}/requests/#{URI.encode(to_string(request_id), &URI.char_unreserved?/1)}",
      method: :get,
      response: [
        {200, {ApifyClient.Schemas.RequestResponse, :t}},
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
  List requests in request queue

  Returns a list of requests. This endpoint is paginated using
  cursor (pagination by `exclusiveStartId` is deprecated) and limit parameters.

  ## Options

    * `client_key`: A unique identifier of the client accessing the request queue. It must
      be a string between 1 and 32 characters long. This identifier is used to
      determine whether the queue was accessed by multiple clients. If
      `clientKey` is not provided,
      the system considers this API call to come from a new client. For
      details, see the `hadMultipleClients` field returned by the [Get request queue head](https://docs.apify.com/api/v2/request-queue-head-get) endpoint.
      
    * `exclusive_start_id`: All requests up to this one (including) are skipped from the result. (Deprecated, use `cursor` instead.)
    * `limit`: Number of keys to be returned. Maximum value is `10000`.
    * `cursor`: A cursor string for pagination, returned in the previous response as `nextCursor`. Use this to retrieve the next page of requests.
    * `filter`: Filter requests by their state. Possible values are `locked` and `pending`. You can combine multiple values separated by commas, which will mean the union of these filters – requests matching any of the specified states will be returned. (Not compatible with deprecated `exclusiveStartId` parameter.)

  """
  @spec list(queue_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.ListOfRequestsResponse.t()} | {:error, ApifyClient.Error.t()}
  def list(queue_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [
            client_key: "clientKey",
            cursor: "cursor",
            exclusive_start_id: "exclusiveStartId",
            filter: "filter",
            limit: "limit"
          ],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [queue_id: queue_id],
      call: {ApifyClient.API.RequestQueues.Requests, :list},
      url:
        "/v2/request-queues/#{URI.encode(to_string(queue_id), &URI.char_unreserved?/1)}/requests",
      method: :get,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.ListOfRequestsResponse, :t}},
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
  Unlock requests in request queue

  Unlocks requests in the queue that are currently locked by the client.

  * If the client is within an Actor run, it unlocks all requests locked by that specific run plus all requests locked by the same clientKey.
  * If the client is outside of an Actor run, it unlocks all requests locked using the same clientKey.

  ## Options

    * `client_key`: A unique identifier of the client accessing the request queue. It must
      be a string between 1 and 32 characters long. This identifier is used to
      determine whether the queue was accessed by multiple clients. If
      `clientKey` is not provided,
      the system considers this API call to come from a new client. For
      details, see the `hadMultipleClients` field returned by the [Get request queue head](https://docs.apify.com/api/v2/request-queue-head-get) endpoint.
      

  """
  @spec unlock(queue_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.UnlockRequestsResponse.t()} | {:error, ApifyClient.Error.t()}
  def unlock(queue_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [client_key: "clientKey"], Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [queue_id: queue_id],
      call: {ApifyClient.API.RequestQueues.Requests, :unlock},
      url:
        "/v2/request-queues/#{URI.encode(to_string(queue_id), &URI.char_unreserved?/1)}/requests/unlock",
      method: :post,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.UnlockRequestsResponse, :t}},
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
  Update request in request queue

  Updates a request in a queue. Mark request as handled by setting
  `request.handledAt = new Date()`.
  If `handledAt` is set, the request will be removed from head of the queue (and unlocked, if applicable).

  ## Options

    * `forefront`: Determines if request should be added to the head of the queue or to the
      end. Default value is `false` (end of queue).
      
    * `client_key`: A unique identifier of the client accessing the request queue. It must
      be a string between 1 and 32 characters long. This identifier is used to
      determine whether the queue was accessed by multiple clients. If
      `clientKey` is not provided,
      the system considers this API call to come from a new client. For
      details, see the `hadMultipleClients` field returned by the [Get request queue head](https://docs.apify.com/api/v2/request-queue-head-get) endpoint.
      

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec update(
          queue_id :: String.t(),
          request_id :: String.t(),
          body :: ApifyClient.Schemas.RequestWithoutId.t(),
          opts :: keyword
        ) ::
          {:ok, ApifyClient.Schemas.UpdateRequestResponse.t()} | {:error, ApifyClient.Error.t()}
  def update(queue_id, request_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [client_key: "clientKey", forefront: "forefront"],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [queue_id: queue_id, request_id: request_id, body: body],
      call: {ApifyClient.API.RequestQueues.Requests, :update},
      url:
        "/v2/request-queues/#{URI.encode(to_string(queue_id), &URI.char_unreserved?/1)}/requests/#{URI.encode(to_string(request_id), &URI.char_unreserved?/1)}",
      body: body,
      method: :put,
      query: query,
      request: [{"application/json", {ApifyClient.Schemas.RequestWithoutId, :t}}],
      response: [
        {200, {ApifyClient.Schemas.UpdateRequestResponse, :t}},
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
