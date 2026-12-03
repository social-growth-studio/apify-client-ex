defmodule ApifyClient.API.ActorTasks.Runs.Last.RequestQueue.Requests.Batch do
  @moduledoc """
  Provides API endpoints related to api/actor tasks/runs/last/request queue/requests/batch
  """

  @default_client ApifyClient.Client

  @doc """
  Batch add requests to the default request queue of an Actor task's last run

  Adds requests to the default request queue of the last Actor task run in batch.

  This endpoint is a shortcut for getting the last task run's `defaultRequestQueueId` and then using the
  [Batch add requests to request queue](https://docs.apify.com/api/v2/request-queue-requests-batch-post) endpoint.

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.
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
          actor_task_id :: String.t(),
          body :: [ApifyClient.Schemas.RequestWithoutId.t()],
          opts :: keyword
        ) :: {:ok, ApifyClient.Schemas.BatchAddResponse.t()} | {:error, ApifyClient.Error.t()}
  def create(actor_task_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [
            client_key: "clientKey",
            forefront: "forefront",
            origin: "origin",
            status: "status"
          ],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id, body: body],
      call: {ApifyClient.API.ActorTasks.Runs.Last.RequestQueue.Requests.Batch, :create},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/request-queue/requests/batch",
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
  Batch delete requests from the default request queue of an Actor task's last run

  Batch-deletes requests from the default request queue of the last Actor task run.

  This endpoint is a shortcut for getting the last task run's `defaultRequestQueueId` and then using the
  [Batch delete requests from request queue](https://docs.apify.com/api/v2/request-queue-requests-batch-delete) endpoint.

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.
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
          actor_task_id :: String.t(),
          body :: [
            ApifyClient.Schemas.RequestToDeleteById.t()
            | ApifyClient.Schemas.RequestToDeleteByUniqueKey.t()
          ],
          opts :: keyword
        ) :: {:ok, ApifyClient.Schemas.BatchDeleteResponse.t()} | {:error, ApifyClient.Error.t()}
  def delete(actor_task_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [client_key: "clientKey", origin: "origin", status: "status"],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id, body: body],
      call: {ApifyClient.API.ActorTasks.Runs.Last.RequestQueue.Requests.Batch, :delete},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/request-queue/requests/batch",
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
