defmodule ApifyClient.API.ActorTasks.Runs.Last.KeyValueStore do
  @moduledoc """
  Provides API endpoints related to api/actor tasks/runs/last/key value store
  """

  @default_client ApifyClient.Client

  @doc """
  Delete the default key-value store of an Actor task's last run

  Deletes the default key-value store of the last Actor task run.

  This endpoint is a shortcut for getting the last task run's `defaultKeyValueStoreId` and then using the
  [Delete key-value store](https://docs.apify.com/api/v2/key-value-store-delete) endpoint.

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.

  """
  @spec delete(actor_task_id :: String.t(), opts :: keyword) ::
          :ok | {:error, ApifyClient.Error.t()}
  def delete(actor_task_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [origin: "origin", status: "status"], Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id],
      call: {ApifyClient.API.ActorTasks.Runs.Last.KeyValueStore, :delete},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/key-value-store",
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
  Get the default key-value store of an Actor task's last run

  Gets an object that contains all the details about the default key-value store of the last Actor task run.

  This endpoint is a shortcut for getting the last task run's `defaultKeyValueStoreId` and then using the
  [Get key-value store](https://docs.apify.com/api/v2/key-value-store-get) endpoint.

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.

  """
  @spec get(actor_task_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.KeyValueStoreResponse.t()} | {:error, ApifyClient.Error.t()}
  def get(actor_task_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [origin: "origin", status: "status"], Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id],
      call: {ApifyClient.API.ActorTasks.Runs.Last.KeyValueStore, :get},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/key-value-store",
      method: :get,
      query: query,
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
  Update the default key-value store of an Actor task's last run

  Updates the default key-value store associated with the last Actor task run.

  This endpoint is a shortcut for getting the last task run's `defaultKeyValueStoreId` and then using the
  [Update key-value store](https://docs.apify.com/api/v2/key-value-store-put) endpoint.

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec update(
          actor_task_id :: String.t(),
          body :: ApifyClient.Schemas.UpdateKeyValueStoreRequest.t(),
          opts :: keyword
        ) ::
          {:ok, ApifyClient.Schemas.KeyValueStoreResponse.t()} | {:error, ApifyClient.Error.t()}
  def update(actor_task_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [origin: "origin", status: "status"], Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id, body: body],
      call: {ApifyClient.API.ActorTasks.Runs.Last.KeyValueStore, :update},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/key-value-store",
      body: body,
      method: :put,
      query: query,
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
