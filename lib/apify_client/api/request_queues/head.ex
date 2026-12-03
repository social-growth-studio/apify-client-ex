defmodule ApifyClient.API.RequestQueues.Head do
  @moduledoc """
  Provides API endpoints related to api/request queues/head
  """

  @default_client ApifyClient.Client

  @doc """
  Get request queue head

  Returns given number of first requests from the queue.

  The response contains the `hadMultipleClients` boolean field which indicates
  that the queue was accessed by more than one client (with unique or empty
  `clientKey`).
  This field is used by [Apify SDK](https://sdk.apify.com) to determine
  whether the local cache is consistent with the request queue, and thus
  optimize performance of certain operations.

  ## Options

    * `limit`: How many items from queue should be returned.
    * `client_key`: A unique identifier of the client accessing the request queue. It must
      be a string between 1 and 32 characters long. This identifier is used to
      determine whether the queue was accessed by multiple clients. If
      `clientKey` is not provided,
      the system considers this API call to come from a new client. For
      details, see the `hadMultipleClients` field returned by the [Get request queue head](https://docs.apify.com/api/v2/request-queue-head-get) endpoint.
      

  """
  @spec get(queue_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.RequestQueueHeadResponse.t()}
          | {:error, ApifyClient.Error.t()}
  def get(queue_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [client_key: "clientKey", limit: "limit"], Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [queue_id: queue_id],
      call: {ApifyClient.API.RequestQueues.Head, :get},
      url: "/v2/request-queues/#{URI.encode(to_string(queue_id), &URI.char_unreserved?/1)}/head",
      method: :get,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.RequestQueueHeadResponse, :t}},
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
  Get and lock request queue head

  Returns the given number of first requests from the queue and locks them for
  the given time.

  If this endpoint locks the request, no other client or run will be able to get and
  lock these requests.

  The response contains the `hadMultipleClients` boolean field which indicates
  that the queue was accessed by more than one client (with unique or empty
  `clientKey`).

  ## Options

    * `lock_secs`: How long the requests will be locked for (in seconds).
    * `limit`: How many items from the queue should be returned.
    * `client_key`: A unique identifier of the client accessing the request queue. It must
      be a string between 1 and 32 characters long. This identifier is used to
      determine whether the queue was accessed by multiple clients. If
      `clientKey` is not provided,
      the system considers this API call to come from a new client. For
      details, see the `hadMultipleClients` field returned by the [Get request queue head](https://docs.apify.com/api/v2/request-queue-head-get) endpoint.
      

  """
  @spec lock(queue_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.LockedRequestQueueHeadResponse.t()}
          | {:error, ApifyClient.Error.t()}
  def lock(queue_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [client_key: "clientKey", limit: "limit", lock_secs: "lockSecs"],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [queue_id: queue_id],
      call: {ApifyClient.API.RequestQueues.Head, :lock},
      url:
        "/v2/request-queues/#{URI.encode(to_string(queue_id), &URI.char_unreserved?/1)}/head/lock",
      method: :post,
      query: query,
      response: [
        {201, {ApifyClient.Schemas.LockedRequestQueueHeadResponse, :t}},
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
