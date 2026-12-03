defmodule ApifyClient.API.ActorRuns.RequestQueue.Requests.Lock do
  @moduledoc """
  Provides API endpoints related to api/actor runs/request queue/requests/lock
  """

  @default_client ApifyClient.Client

  @doc """
  Delete lock on request in the default request queue of an Actor run

  Deletes a request lock in the default request queue of the Actor run.

  This endpoint is a shortcut for getting the run's `defaultRequestQueueId` and then using the
  [Delete lock on request in request queue](https://docs.apify.com/api/v2/request-queue-request-lock-delete) endpoint.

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
  @spec delete(run_id :: String.t(), request_id :: String.t(), opts :: keyword) ::
          :ok | {:error, ApifyClient.Error.t()}
  def delete(run_id, request_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [client_key: "clientKey", forefront: "forefront"],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [run_id: run_id, request_id: request_id],
      call: {ApifyClient.API.ActorRuns.RequestQueue.Requests.Lock, :delete},
      url:
        "/v2/actor-runs/#{URI.encode(to_string(run_id), &URI.char_unreserved?/1)}/request-queue/requests/#{URI.encode(to_string(request_id), &URI.char_unreserved?/1)}/lock",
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
  Prolong lock on request in the default request queue of an Actor run

  Prolongs a request lock in the default request queue of the Actor run.

  This endpoint is a shortcut for getting the run's `defaultRequestQueueId` and then using the
  [Prolong lock on request in request queue](https://docs.apify.com/api/v2/request-queue-request-lock-put) endpoint.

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
  @spec update(run_id :: String.t(), request_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.ProlongRequestLockResponse.t()}
          | {:error, ApifyClient.Error.t()}
  def update(run_id, request_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [client_key: "clientKey", forefront: "forefront", lock_secs: "lockSecs"],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [run_id: run_id, request_id: request_id],
      call: {ApifyClient.API.ActorRuns.RequestQueue.Requests.Lock, :update},
      url:
        "/v2/actor-runs/#{URI.encode(to_string(run_id), &URI.char_unreserved?/1)}/request-queue/requests/#{URI.encode(to_string(request_id), &URI.char_unreserved?/1)}/lock",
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
