defmodule ApifyClient.API.ActorTasks.Runs.Last.RequestQueue.Requests do
  @moduledoc """
  Provides API endpoints related to api/actor tasks/runs/last/request queue/requests
  """

  @default_client ApifyClient.Client

  @doc """
  Add request to the default request queue of an Actor task's last run

  Adds a request to the default request queue of the last Actor task run.

  This endpoint is a shortcut for getting the last task run's `defaultRequestQueueId` and then using the
  [Add request to request queue](https://docs.apify.com/api/v2/request-queue-requests-post) endpoint.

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
          body :: ApifyClient.Schemas.RequestWithoutId.t(),
          opts :: keyword
        ) :: {:ok, ApifyClient.Schemas.AddRequestResponse.t()} | {:error, ApifyClient.Error.t()}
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
      call: {ApifyClient.API.ActorTasks.Runs.Last.RequestQueue.Requests, :create},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/request-queue/requests",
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
  Delete request from the default request queue of an Actor task's last run

  Deletes a request from the default request queue of the last Actor task run.

  This endpoint is a shortcut for getting the last task run's `defaultRequestQueueId` and then using the
  [Delete request from request queue](https://docs.apify.com/api/v2/request-queue-request-delete) endpoint.

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.
    * `client_key`: A unique identifier of the client accessing the request queue. It must
      be a string between 1 and 32 characters long. This identifier is used to
      determine whether the queue was accessed by multiple clients. If
      `clientKey` is not provided,
      the system considers this API call to come from a new client. For
      details, see the `hadMultipleClients` field returned by the [Get request queue head](https://docs.apify.com/api/v2/request-queue-head-get) endpoint.
      

  """
  @spec delete(actor_task_id :: String.t(), request_id :: String.t(), opts :: keyword) ::
          :ok | {:error, ApifyClient.Error.t()}
  def delete(actor_task_id, request_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [client_key: "clientKey", origin: "origin", status: "status"],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id, request_id: request_id],
      call: {ApifyClient.API.ActorTasks.Runs.Last.RequestQueue.Requests, :delete},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/request-queue/requests/#{URI.encode(to_string(request_id), &URI.char_unreserved?/1)}",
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
  Get request from the default request queue of an Actor task's last run

  Returns a request from the default request queue of the last Actor task run.

  This endpoint is a shortcut for getting the last task run's `defaultRequestQueueId` and then using the
  [Get request from request queue](https://docs.apify.com/api/v2/request-queue-request-get) endpoint.

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.

  """
  @spec get(actor_task_id :: String.t(), request_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.RequestResponse.t()} | {:error, ApifyClient.Error.t()}
  def get(actor_task_id, request_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [origin: "origin", status: "status"], Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id, request_id: request_id],
      call: {ApifyClient.API.ActorTasks.Runs.Last.RequestQueue.Requests, :get},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/request-queue/requests/#{URI.encode(to_string(request_id), &URI.char_unreserved?/1)}",
      method: :get,
      query: query,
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
  List requests in the default request queue of an Actor task's last run

  Returns a list of requests from the default request queue of the last Actor task run.

  This endpoint is a shortcut for getting the last task run's `defaultRequestQueueId` and then using the
  [List requests in request queue](https://docs.apify.com/api/v2/request-queue-requests-get) endpoint.

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.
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
  @spec list(actor_task_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.ListOfRequestsResponse.t()} | {:error, ApifyClient.Error.t()}
  def list(actor_task_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [
            client_key: "clientKey",
            cursor: "cursor",
            exclusive_start_id: "exclusiveStartId",
            filter: "filter",
            limit: "limit",
            origin: "origin",
            status: "status"
          ],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id],
      call: {ApifyClient.API.ActorTasks.Runs.Last.RequestQueue.Requests, :list},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/request-queue/requests",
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
  Unlock requests in the default request queue of an Actor task's last run

  Unlocks requests in the default request queue of the last Actor task run that are currently locked by the client.

  This endpoint is a shortcut for getting the last task run's `defaultRequestQueueId` and then using the
  [Unlock requests in request queue](https://docs.apify.com/api/v2/request-queue-requests-unlock-post) endpoint.

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.
    * `client_key`: A unique identifier of the client accessing the request queue. It must
      be a string between 1 and 32 characters long. This identifier is used to
      determine whether the queue was accessed by multiple clients. If
      `clientKey` is not provided,
      the system considers this API call to come from a new client. For
      details, see the `hadMultipleClients` field returned by the [Get request queue head](https://docs.apify.com/api/v2/request-queue-head-get) endpoint.
      

  """
  @spec unlock(actor_task_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.UnlockRequestsResponse.t()} | {:error, ApifyClient.Error.t()}
  def unlock(actor_task_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [client_key: "clientKey", origin: "origin", status: "status"],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id],
      call: {ApifyClient.API.ActorTasks.Runs.Last.RequestQueue.Requests, :unlock},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/request-queue/requests/unlock",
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
  Update request in the default request queue of an Actor task's last run

  Updates a request in the default request queue of the last Actor task run.

  This endpoint is a shortcut for getting the last task run's `defaultRequestQueueId` and then using the
  [Update request in request queue](https://docs.apify.com/api/v2/request-queue-request-put) endpoint.

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.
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
          actor_task_id :: String.t(),
          request_id :: String.t(),
          body :: ApifyClient.Schemas.RequestWithoutId.t(),
          opts :: keyword
        ) ::
          {:ok, ApifyClient.Schemas.UpdateRequestResponse.t()} | {:error, ApifyClient.Error.t()}
  def update(actor_task_id, request_id, body, opts \\ []) do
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
      args: [actor_task_id: actor_task_id, request_id: request_id, body: body],
      call: {ApifyClient.API.ActorTasks.Runs.Last.RequestQueue.Requests, :update},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/request-queue/requests/#{URI.encode(to_string(request_id), &URI.char_unreserved?/1)}",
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
