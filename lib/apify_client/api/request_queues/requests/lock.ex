defmodule ApifyClient.API.RequestQueues.Requests.Lock do
  @moduledoc """
  Provides API endpoints related to api/request queues/requests/lock
  """

  @default_client ApifyClient.Client

  @doc """
  Delete lock on request in request queue

  Deletes a request lock. The request lock can be deleted only by the client
  that has locked it using [Get and lock head
  operation](https://docs.apify.com/api/v2/request-queue-head-lock-post).

  The clientKey identifier is used for locking and unlocking requests.
  You can delete or prolong the lock only for requests that were locked by the same client key or from the same Actor run.

  ## Options

    * `client_key`: A unique identifier of the client accessing the request queue. It must
      be a string between 1 and 32 characters long. This identifier is used to
      determine whether the queue was accessed by multiple clients. If
      `clientKey` is not provided,
      the system considers this API call to come from a new client. For
      details, see the `hadMultipleClients` field returned by the [Get request queue head](https://docs.apify.com/api/v2/request-queue-head-get) endpoint.
      
    * `forefront`: Determines if request should be added to the head of the queue or to the
      end after lock was removed.
      

  """
  @spec delete(queue_id :: String.t(), request_id :: String.t(), opts :: keyword) ::
          :ok | {:error, ApifyClient.Error.t()}
  def delete(queue_id, request_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [client_key: "clientKey", forefront: "forefront"],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [queue_id: queue_id, request_id: request_id],
      call: {ApifyClient.API.RequestQueues.Requests.Lock, :delete},
      url:
        "/v2/request-queues/#{URI.encode(to_string(queue_id), &URI.char_unreserved?/1)}/requests/#{URI.encode(to_string(request_id), &URI.char_unreserved?/1)}/lock",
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
  Prolong lock on request in request queue

  Prolongs request lock. The request lock can be prolonged only by the client
  that has locked it using [Get and lock head
  operation](https://docs.apify.com/api/v2/request-queue-head-lock-post).

  The clientKey identifier is used for locking and unlocking requests.
  You can delete or prolong the lock only for requests that were locked by the same client key or from the same Actor run.

  ## Options

    * `lock_secs`: How long the requests will be locked for (in seconds).
    * `client_key`: A unique identifier of the client accessing the request queue. It must
      be a string between 1 and 32 characters long. This identifier is used to
      determine whether the queue was accessed by multiple clients. If
      `clientKey` is not provided,
      the system considers this API call to come from a new client. For
      details, see the `hadMultipleClients` field returned by the [Get request queue head](https://docs.apify.com/api/v2/request-queue-head-get) endpoint.
      
    * `forefront`: Determines if request should be added to the head of the queue or to the
      end after lock expires.
      

  """
  @spec update(queue_id :: String.t(), request_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.ProlongRequestLockResponse.t()}
          | {:error, ApifyClient.Error.t()}
  def update(queue_id, request_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [client_key: "clientKey", forefront: "forefront", lock_secs: "lockSecs"],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [queue_id: queue_id, request_id: request_id],
      call: {ApifyClient.API.RequestQueues.Requests.Lock, :update},
      url:
        "/v2/request-queues/#{URI.encode(to_string(queue_id), &URI.char_unreserved?/1)}/requests/#{URI.encode(to_string(request_id), &URI.char_unreserved?/1)}/lock",
      method: :put,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.ProlongRequestLockResponse, :t}},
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
