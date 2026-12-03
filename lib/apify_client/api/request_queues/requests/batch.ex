defmodule ApifyClient.API.RequestQueues.Requests.Batch do
  @moduledoc """
  Provides API endpoints related to api/request queues/requests/batch
  """

  @default_client ApifyClient.Client

  @doc """
  Batch add requests to request queue

  Adds requests to the queue in batch. The maximum requests in batch is limited
  to 25. The response contains an array of unprocessed and processed requests.
  If any add operation fails because the request queue rate limit is exceeded
  or an internal failure occurs,
  the failed request is returned in the unprocessedRequests response
  parameter.
  You can resend these requests to add. It is recommended to use an
  exponential backoff algorithm for these retries.
  If a request with the same `uniqueKey` was already present in the queue,
  then it returns an ID of the existing request.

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
          body :: [map | ApifyClient.Schemas.RequestWithoutId.t()],
          opts :: keyword
        ) :: {:ok, ApifyClient.Schemas.BatchAddResult.t()} | {:error, ApifyClient.Error.t()}
  def create(queue_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [client_key: "clientKey", forefront: "forefront"],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [queue_id: queue_id, body: body],
      call: {ApifyClient.API.RequestQueues.Requests.Batch, :create},
      url:
        "/v2/request-queues/#{URI.encode(to_string(queue_id), &URI.char_unreserved?/1)}/requests/batch",
      body: body,
      method: :post,
      query: query,
      request: [{"application/json", [{ApifyClient.Schemas.RequestWithoutId, :t}]}],
      response: [
        {201, {ApifyClient.Schemas.BatchAddResponse, :t}},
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
  Batch delete requests from request queue

  Batch-deletes given requests from the queue. The number of requests in a
  batch is limited to 25. The response contains an array of unprocessed and
  processed requests.
  If any delete operation fails because the request queue rate limit is
  exceeded or an internal failure occurs,
  the failed request is returned in the `unprocessedRequests` response
  parameter.
  You can re-send these delete requests. It is recommended to use an
  exponential backoff algorithm for these retries.
  Each request is identified by its ID or uniqueKey parameter. You can use
  either of them to identify the request.

  ## Options

    * `client_key`: A unique identifier of the client accessing the request queue. It must
      be a string between 1 and 32 characters long. This identifier is used to
      determine whether the queue was accessed by multiple clients. If
      `clientKey` is not provided,
      the system considers this API call to come from a new client. For
      details, see the `hadMultipleClients` field returned by the [Get request queue head](https://docs.apify.com/api/v2/request-queue-head-get) endpoint.
      

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec delete(
          queue_id :: String.t(),
          body :: [
            map
            | ApifyClient.Schemas.RequestToDeleteById.t()
            | ApifyClient.Schemas.RequestToDeleteByUniqueKey.t()
          ],
          opts :: keyword
        ) :: {:ok, ApifyClient.Schemas.BatchDeleteResult.t()} | {:error, ApifyClient.Error.t()}
  def delete(queue_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [client_key: "clientKey"], Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [queue_id: queue_id, body: body],
      call: {ApifyClient.API.RequestQueues.Requests.Batch, :delete},
      url:
        "/v2/request-queues/#{URI.encode(to_string(queue_id), &URI.char_unreserved?/1)}/requests/batch",
      body: body,
      method: :delete,
      query: query,
      request: [
        {"application/json",
         [
           union: [
             {ApifyClient.Schemas.RequestToDeleteById, :t},
             {ApifyClient.Schemas.RequestToDeleteByUniqueKey, :t}
           ]
         ]}
      ],
      response: [
        {200, {ApifyClient.Schemas.BatchDeleteResponse, :t}},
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
