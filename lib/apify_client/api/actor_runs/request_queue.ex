defmodule ApifyClient.API.ActorRuns.RequestQueue do
  @moduledoc """
  Provides API endpoints related to api/actor runs/request queue
  """

  @default_client ApifyClient.Client

  @doc """
  Delete the default request queue of an Actor run

  Deletes the default request queue associated with an Actor run.

  This endpoint is a shortcut for getting the run's `defaultRequestQueueId` and then using the
  [Delete request queue](https://docs.apify.com/api/v2/request-queue-delete) endpoint.

  """
  @spec delete(run_id :: String.t(), opts :: keyword) :: :ok | {:error, ApifyClient.Error.t()}
  def delete(run_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [run_id: run_id],
      call: {ApifyClient.API.ActorRuns.RequestQueue, :delete},
      url:
        "/v2/actor-runs/#{URI.encode(to_string(run_id), &URI.char_unreserved?/1)}/request-queue",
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
  Get the default request queue of an Actor run

  Returns the default request queue associated with an Actor run.

  This endpoint is a shortcut for getting the run's `defaultRequestQueueId` and then using the
  [Get request queue](https://docs.apify.com/api/v2/request-queue-get) endpoint.

  """
  @spec get(run_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.RequestQueueResponse.t()} | {:error, ApifyClient.Error.t()}
  def get(run_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [run_id: run_id],
      call: {ApifyClient.API.ActorRuns.RequestQueue, :get},
      url:
        "/v2/actor-runs/#{URI.encode(to_string(run_id), &URI.char_unreserved?/1)}/request-queue",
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
  Update the default request queue of an Actor run

  Updates the default request queue associated with an Actor run.

  This endpoint is a shortcut for getting the run's `defaultRequestQueueId` and then using the
  [Update request queue](https://docs.apify.com/api/v2/request-queue-put) endpoint.

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec update(run_id :: String.t(), body :: map, opts :: keyword) ::
          {:ok, ApifyClient.Schemas.RequestQueueResponse.t()} | {:error, ApifyClient.Error.t()}
  def update(run_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [run_id: run_id, body: body],
      call: {ApifyClient.API.ActorRuns.RequestQueue, :update},
      url:
        "/v2/actor-runs/#{URI.encode(to_string(run_id), &URI.char_unreserved?/1)}/request-queue",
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
