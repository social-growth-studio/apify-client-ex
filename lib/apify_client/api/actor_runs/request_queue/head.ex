defmodule ApifyClient.API.ActorRuns.RequestQueue.Head do
  @moduledoc """
  Provides API endpoints related to api/actor runs/request queue/head
  """

  @default_client ApifyClient.Client

  @doc """
  Get the default request queue head for an Actor run

  Returns the given number of first requests from the default request queue of the Actor run.

  This endpoint is a shortcut for getting the run's `defaultRequestQueueId` and then using the
  [Get request queue head](https://docs.apify.com/api/v2/request-queue-head-get) endpoint.

  ## Options

    * `limit`: How many items from queue should be returned.
    * `client_key`: A unique identifier of the client accessing the request queue. It must
      be a string between 1 and 32 characters long. This identifier is used to
      determine whether the queue was accessed by multiple clients. If
      `clientKey` is not provided,
      the system considers this API call to come from a new client. For
      details, see the `hadMultipleClients` field returned by the [Get request queue head](https://docs.apify.com/api/v2/request-queue-head-get) endpoint.
      

  """
  @spec get(run_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.RequestQueueHeadResponse.t()}
          | {:error, ApifyClient.Error.t()}
  def get(run_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [client_key: "clientKey", limit: "limit"], Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [run_id: run_id],
      call: {ApifyClient.API.ActorRuns.RequestQueue.Head, :get},
      url:
        "/v2/actor-runs/#{URI.encode(to_string(run_id), &URI.char_unreserved?/1)}/request-queue/head",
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
  Get and lock the default request queue head for an Actor run

  Returns the given number of first requests from the default request queue of the Actor run
  and locks them for the given time.

  This endpoint is a shortcut for getting the run's `defaultRequestQueueId` and then using the
  [Get and lock request queue head](https://docs.apify.com/api/v2/request-queue-head-lock-post) endpoint.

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
  @spec lock(run_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.LockedRequestQueueHeadResponse.t()}
          | {:error, ApifyClient.Error.t()}
  def lock(run_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [client_key: "clientKey", limit: "limit", lock_secs: "lockSecs"],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [run_id: run_id],
      call: {ApifyClient.API.ActorRuns.RequestQueue.Head, :lock},
      url:
        "/v2/actor-runs/#{URI.encode(to_string(run_id), &URI.char_unreserved?/1)}/request-queue/head/lock",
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
