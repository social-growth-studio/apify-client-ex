defmodule ApifyClient.API.Datasets do
  @moduledoc """
  Provides API endpoints related to api/datasets
  """

  @default_client ApifyClient.Client

  @doc """
  Create dataset

  Creates a dataset and returns its object.
  Keep in mind that data stored under unnamed dataset follows [data retention period](https://docs.apify.com/platform/storage#data-retention).
  It creates a dataset with the given name if the parameter name is used.
  If a dataset with the given name already exists then returns its object.

  ## Options

    * `name`: Custom unique name to easily identify the dataset in the future.

  """
  @spec create(opts :: keyword) ::
          {:ok, ApifyClient.Schemas.DatasetResponse.t()} | {:error, ApifyClient.Error.t()}
  def create(opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [name: "name"], Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [],
      call: {ApifyClient.API.Datasets, :create},
      url: "/v2/datasets",
      method: :post,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.DatasetResponse, :t}},
        {201, {ApifyClient.Schemas.DatasetResponse, :t}},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
        {401, {ApifyClient.Schemas.ErrorResponse, :t}},
        {403, {ApifyClient.Schemas.ErrorResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Delete dataset

  Deletes a specific dataset.
  """
  @spec delete(dataset_id :: String.t(), opts :: keyword) :: :ok | {:error, ApifyClient.Error.t()}
  def delete(dataset_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [dataset_id: dataset_id],
      call: {ApifyClient.API.Datasets, :delete},
      url: "/v2/datasets/#{URI.encode(to_string(dataset_id), &URI.char_unreserved?/1)}",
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
  Get dataset

  Returns dataset object for given dataset ID.

  This does not return dataset items, only information about the storage itself.
  To retrieve dataset items, use the [Get dataset items](https://docs.apify.com/api/v2/dataset-items-get) endpoint.

  :::note

  Keep in mind that attributes `itemCount` and `cleanItemCount` are not propagated right away after data are pushed into a dataset.

  :::

  There is a short period (up to 5 seconds) during which these counters may not match with exact counts in dataset items.

  """
  @spec get(dataset_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.DatasetResponse.t()} | {:error, ApifyClient.Error.t()}
  def get(dataset_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [dataset_id: dataset_id],
      call: {ApifyClient.API.Datasets, :get},
      url: "/v2/datasets/#{URI.encode(to_string(dataset_id), &URI.char_unreserved?/1)}",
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
  Get list of datasets

  Lists all of a user's datasets.

  The response is a JSON array of objects,
  where each object contains basic information about one dataset.

  By default, the objects are sorted by the `createdAt` field in ascending
  order, therefore you can use pagination to incrementally fetch all datasets while new
  ones are still being created. To sort them in descending order, use `desc=1`
  parameter. The endpoint supports pagination using `limit` and `offset`
  parameters and it will not return more than 1000 array elements.

  ## Options

    * `offset`: Number of items that should be skipped at the start. The default value is `0`.
      
    * `limit`: Maximum number of items to return. The default value as well as the maximum is `1000`.
      
    * `desc`: If `true` or `1` then the objects are sorted by the `createdAt` field in
      descending order. By default, they are sorted in ascending order.
      
    * `unnamed`: If `true` or `1` then all the storages are returned. By default, only
      named storages are returned.
      
    * `ownership`: Filter by ownership. If this parameter is omitted, all accessible datasets are returned.
      
      - `ownedByMe`: Return only datasets owned by the user.
      - `sharedWithMe`: Return only datasets shared with the user by other users.
      

  """
  @spec list(opts :: keyword) ::
          {:ok, ApifyClient.Schemas.ListOfDatasetsResponse.t()} | {:error, ApifyClient.Error.t()}
  def list(opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [
            desc: "desc",
            limit: "limit",
            offset: "offset",
            ownership: "ownership",
            unnamed: "unnamed"
          ],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [],
      call: {ApifyClient.API.Datasets, :list},
      url: "/v2/datasets",
      method: :get,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.ListOfDatasetsResponse, :t}},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
        {401, {ApifyClient.Schemas.ErrorResponse, :t}},
        {403, {ApifyClient.Schemas.ErrorResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get dataset statistics

  Returns statistics for given dataset.

  Provides only [field statistics](https://docs.apify.com/platform/actors/development/actor-definition/dataset-schema/validation#dataset-field-statistics).

  """
  @spec statistics(dataset_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.DatasetStatisticsResponse.t()}
          | {:error, ApifyClient.Error.t()}
  def statistics(dataset_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [dataset_id: dataset_id],
      call: {ApifyClient.API.Datasets, :statistics},
      url:
        "/v2/datasets/#{URI.encode(to_string(dataset_id), &URI.char_unreserved?/1)}/statistics",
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
  Update dataset

  Updates a dataset's name and general resource access level using a value specified by a JSON object passed in the PUT payload.
  The response is the updated dataset object, as returned by the [Get dataset](https://docs.apify.com/api/v2/dataset-get) API endpoint.

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec update(
          dataset_id :: String.t(),
          body :: ApifyClient.Schemas.UpdateDatasetRequest.t(),
          opts :: keyword
        ) :: {:ok, ApifyClient.Schemas.DatasetResponse.t()} | {:error, ApifyClient.Error.t()}
  def update(dataset_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [dataset_id: dataset_id, body: body],
      call: {ApifyClient.API.Datasets, :update},
      url: "/v2/datasets/#{URI.encode(to_string(dataset_id), &URI.char_unreserved?/1)}",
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
