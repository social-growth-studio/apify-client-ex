defmodule ApifyClient.API.ActorRuns.KeyValueStore do
  @moduledoc """
  Provides API endpoints related to api/actor runs/key value store
  """

  @default_client ApifyClient.Client

  @doc """
  Delete the default key-value store of an Actor run

  Delete the default key-value store.

  This endpoint is a shortcut for getting the run's `defaultKeyValueStoreId` and then using the
  [Delete key-value store](https://docs.apify.com/api/v2/key-value-store-delete) endpoint.

  """
  @spec delete(run_id :: String.t(), opts :: keyword) :: :ok | {:error, ApifyClient.Error.t()}
  def delete(run_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [run_id: run_id],
      call: {ApifyClient.API.ActorRuns.KeyValueStore, :delete},
      url:
        "/v2/actor-runs/#{URI.encode(to_string(run_id), &URI.char_unreserved?/1)}/key-value-store",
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
  Get the default key-value store of an Actor run

  Gets an object that contains all the details about the default key-value
  store.

  This endpoint is a shortcut for getting the run's `defaultKeyValueStoreId` and then using the
  [Get key-value store](https://docs.apify.com/api/v2/key-value-store-get) endpoint.

  """
  @spec get(run_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.KeyValueStoreResponse.t()} | {:error, ApifyClient.Error.t()}
  def get(run_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [run_id: run_id],
      call: {ApifyClient.API.ActorRuns.KeyValueStore, :get},
      url:
        "/v2/actor-runs/#{URI.encode(to_string(run_id), &URI.char_unreserved?/1)}/key-value-store",
      method: :get,
      response: [
        {200, {ApifyClient.Schemas.KeyValueStoreResponse, :t}},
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
  Update the default key-value store of an Actor run

  Updates the default key-value store's name and general resource access level using a value specified by a JSON object
  passed in the PUT payload.

  This endpoint is a shortcut for getting the run's `defaultKeyValueStoreId` and then using the
  [Update key-value store](https://docs.apify.com/api/v2/key-value-store-put) endpoint.

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec update(
          run_id :: String.t(),
          body :: ApifyClient.Schemas.UpdateKeyValueStoreRequest.t(),
          opts :: keyword
        ) ::
          {:ok, ApifyClient.Schemas.KeyValueStoreResponse.t()} | {:error, ApifyClient.Error.t()}
  def update(run_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [run_id: run_id, body: body],
      call: {ApifyClient.API.ActorRuns.KeyValueStore, :update},
      url:
        "/v2/actor-runs/#{URI.encode(to_string(run_id), &URI.char_unreserved?/1)}/key-value-store",
      body: body,
      method: :put,
      request: [{"application/json", {ApifyClient.Schemas.UpdateKeyValueStoreRequest, :t}}],
      response: [
        {200, {ApifyClient.Schemas.KeyValueStoreResponse, :t}},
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
