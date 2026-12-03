defmodule ApifyClient.API.ActorTasks.Runs.Last.RequestQueue.Head do
  @moduledoc """
  Provides API endpoints related to api/actor tasks/runs/last/request queue/head
  """

  @default_client ApifyClient.Client

  @doc """
  Get the default request queue head for an Actor task's last run

  Returns the given number of first requests from the default request queue of the last Actor task run.

  This endpoint is a shortcut for getting the last task run's `defaultRequestQueueId` and then using the
  [Get request queue head](https://docs.apify.com/api/v2/request-queue-head-get) endpoint.

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.
    * `limit`: How many items from queue should be returned.
    * `client_key`: A unique identifier of the client accessing the request queue. It must
      be a string between 1 and 32 characters long. This identifier is used to
      determine whether the queue was accessed by multiple clients. If
      `clientKey` is not provided,
      the system considers this API call to come from a new client. For
      details, see the `hadMultipleClients` field returned by the [Get request queue head](https://docs.apify.com/api/v2/request-queue-head-get) endpoint.
      

  """
  @spec get(actor_task_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.RequestQueueHeadResponse.t()}
          | {:error, ApifyClient.Error.t()}
  def get(actor_task_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [
            client_key: "clientKey",
            limit: "limit",
            origin: "origin",
            status: "status"
          ],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id],
      call: {ApifyClient.API.ActorTasks.Runs.Last.RequestQueue.Head, :get},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/request-queue/head",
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
  Get and lock the default request queue head for an Actor task's last run

  Returns the given number of first requests from the default request queue of the last Actor task run
  and locks them for the given time.

  This endpoint is a shortcut for getting the last task run's `defaultRequestQueueId` and then using the
  [Get and lock request queue head](https://docs.apify.com/api/v2/request-queue-head-lock-post) endpoint.

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.
    * `lock_secs`: How long the requests will be locked for (in seconds).
    * `limit`: How many items from the queue should be returned.
    * `client_key`: A unique identifier of the client accessing the request queue. It must
      be a string between 1 and 32 characters long. This identifier is used to
      determine whether the queue was accessed by multiple clients. If
      `clientKey` is not provided,
      the system considers this API call to come from a new client. For
      details, see the `hadMultipleClients` field returned by the [Get request queue head](https://docs.apify.com/api/v2/request-queue-head-get) endpoint.
      

  """
  @spec lock(actor_task_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.LockedRequestQueueHeadResponse.t()}
          | {:error, ApifyClient.Error.t()}
  def lock(actor_task_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [
            client_key: "clientKey",
            limit: "limit",
            lock_secs: "lockSecs",
            origin: "origin",
            status: "status"
          ],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id],
      call: {ApifyClient.API.ActorTasks.Runs.Last.RequestQueue.Head, :lock},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/request-queue/head/lock",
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
