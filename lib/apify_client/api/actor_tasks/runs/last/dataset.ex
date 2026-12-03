defmodule ApifyClient.API.ActorTasks.Runs.Last.Dataset do
  @moduledoc """
  Provides API endpoints related to api/actor tasks/runs/last/dataset
  """

  @default_client ApifyClient.Client

  @doc """
  Delete the default dataset of an Actor task's last run

  Deletes the default dataset associated with the last Actor task run.

  This endpoint is a shortcut for getting the last task run's `defaultDatasetId` and then using the
  [Delete dataset](https://docs.apify.com/api/v2/dataset-delete) endpoint.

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
      call: {ApifyClient.API.ActorTasks.Runs.Last.Dataset, :delete},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/dataset",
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
  Get the default dataset of an Actor task's last run

  Returns the default dataset associated with the last Actor task run.

  This endpoint is a shortcut for getting the last task run's `defaultDatasetId` and then using the
  [Get dataset](https://docs.apify.com/api/v2/dataset-get) endpoint.

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.

  """
  @spec get(actor_task_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.DatasetResponse.t()} | {:error, ApifyClient.Error.t()}
  def get(actor_task_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [origin: "origin", status: "status"], Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id],
      call: {ApifyClient.API.ActorTasks.Runs.Last.Dataset, :get},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/dataset",
      method: :get,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.DatasetResponse, :t}},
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
  Get the default dataset statistics for an Actor task's last run

  Returns statistics for the last Actor task run's default dataset.

  This endpoint is a shortcut that resolves the last task run's `defaultDatasetId` and proxies to the
  [Get dataset statistics](https://docs.apify.com/api/v2/dataset-statistics-get) endpoint.

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.

  """
  @spec statistics(actor_task_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.DatasetStatisticsResponse.t()}
          | {:error, ApifyClient.Error.t()}
  def statistics(actor_task_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [origin: "origin", status: "status"], Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id],
      call: {ApifyClient.API.ActorTasks.Runs.Last.Dataset, :statistics},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/dataset/statistics",
      method: :get,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.DatasetStatisticsResponse, :t}},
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
  Update the default dataset of an Actor task's last run

  Updates the default dataset associated with the last Actor task run.

  This endpoint is a shortcut for getting the last task run's `defaultDatasetId` and then using the
  [Update dataset](https://docs.apify.com/api/v2/dataset-put) endpoint.

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec update(
          actor_task_id :: String.t(),
          body :: ApifyClient.Schemas.UpdateDatasetRequest.t(),
          opts :: keyword
        ) :: {:ok, ApifyClient.Schemas.DatasetResponse.t()} | {:error, ApifyClient.Error.t()}
  def update(actor_task_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [origin: "origin", status: "status"], Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id, body: body],
      call: {ApifyClient.API.ActorTasks.Runs.Last.Dataset, :update},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/dataset",
      body: body,
      method: :put,
      query: query,
      request: [{"application/json", {ApifyClient.Schemas.UpdateDatasetRequest, :t}}],
      response: [
        {200, {ApifyClient.Schemas.DatasetResponse, :t}},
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
