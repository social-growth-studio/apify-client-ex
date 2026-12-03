defmodule ApifyClient.API.ActorRuns.Dataset do
  @moduledoc """
  Provides API endpoints related to api/actor runs/dataset
  """

  @default_client ApifyClient.Client

  @doc """
  Delete the default dataset of an Actor run

  Deletes default dataset associated with an Actor run.

  This endpoint is a shortcut for getting the last run's `defaultDatasetId` and then using the
  [Delete dataset](https://docs.apify.com/api/v2/dataset-delete) endpoint.

  """
  @spec delete(run_id :: String.t(), opts :: keyword) :: :ok | {:error, ApifyClient.Error.t()}
  def delete(run_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [run_id: run_id],
      call: {ApifyClient.API.ActorRuns.Dataset, :delete},
      url: "/v2/actor-runs/#{URI.encode(to_string(run_id), &URI.char_unreserved?/1)}/dataset",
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
  Get the default dataset of an Actor run

  Returns the default dataset associated with an Actor run.

  This endpoint is a shortcut for getting the run's `defaultDatasetId` and then using the
  [Get dataset](https://docs.apify.com/api/v2/dataset-get) endpoint.

  """
  @spec get(run_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.DatasetResponse.t()} | {:error, ApifyClient.Error.t()}
  def get(run_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [run_id: run_id],
      call: {ApifyClient.API.ActorRuns.Dataset, :get},
      url: "/v2/actor-runs/#{URI.encode(to_string(run_id), &URI.char_unreserved?/1)}/dataset",
      method: :get,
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
  Get the default dataset statistics for an Actor run

  Returns statistics for the Actor run's default dataset.

  This endpoint is a shortcut that resolves the run's `defaultDatasetId` and proxies to the
  [Get dataset statistics](https://docs.apify.com/api/v2/dataset-statistics-get) endpoint.

  """
  @spec statistics(run_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.DatasetStatisticsResponse.t()}
          | {:error, ApifyClient.Error.t()}
  def statistics(run_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [run_id: run_id],
      call: {ApifyClient.API.ActorRuns.Dataset, :statistics},
      url:
        "/v2/actor-runs/#{URI.encode(to_string(run_id), &URI.char_unreserved?/1)}/dataset/statistics",
      method: :get,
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
  Update the default dataset of an Actor run

  Updates the default dataset associated with an Actor run.

  This endpoint is a shortcut for getting the run's `defaultDatasetId` and then using the
  [Update dataset](https://docs.apify.com/api/v2/dataset-put) endpoint.

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec update(
          run_id :: String.t(),
          body :: ApifyClient.Schemas.UpdateDatasetRequest.t(),
          opts :: keyword
        ) :: {:ok, ApifyClient.Schemas.DatasetResponse.t()} | {:error, ApifyClient.Error.t()}
  def update(run_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [run_id: run_id, body: body],
      call: {ApifyClient.API.ActorRuns.Dataset, :update},
      url: "/v2/actor-runs/#{URI.encode(to_string(run_id), &URI.char_unreserved?/1)}/dataset",
      body: body,
      method: :put,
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
