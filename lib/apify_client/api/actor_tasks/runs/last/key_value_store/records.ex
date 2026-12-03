defmodule ApifyClient.API.ActorTasks.Runs.Last.KeyValueStore.Records do
  @moduledoc """
  Provides API endpoints related to api/actor tasks/runs/last/key value store/records
  """

  @default_client ApifyClient.Client

  @doc """
  Delete record from the default key-value store of an Actor task's last run

  Removes a record specified by a key from the default key-value store of the last Actor task run.

  This endpoint is a shortcut for getting the last task run's `defaultKeyValueStoreId` and then using the
  [Delete key-value store record](https://docs.apify.com/api/v2/key-value-store-record-delete) endpoint.

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.

  """
  @spec delete(actor_task_id :: String.t(), record_key :: String.t(), opts :: keyword) ::
          :ok | {:error, ApifyClient.Error.t()}
  def delete(actor_task_id, record_key, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [origin: "origin", status: "status"], Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id, record_key: record_key],
      call: {ApifyClient.API.ActorTasks.Runs.Last.KeyValueStore.Records, :delete},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/key-value-store/records/#{URI.encode(to_string(record_key), &URI.char_unreserved?/1)}",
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
  Get record from the default key-value store of an Actor task's last run

  Gets a value stored under a specific key in the default key-value store of the last Actor task run.

  This endpoint is a shortcut for getting the last task run's `defaultKeyValueStoreId` and then using the
  [Get key-value store record](https://docs.apify.com/api/v2/key-value-store-record-get) endpoint.

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.
    * `signature`: Signature used for the access.
    * `attachment`: If `true` or `1`, the response will be served with `Content-Disposition: attachment` header,
      causing web browsers to offer downloading HTML records instead of displaying them.
      

  """
  @spec get(actor_task_id :: String.t(), record_key :: String.t(), opts :: keyword) ::
          {:ok, map} | {:error, ApifyClient.Error.t()}
  def get(actor_task_id, record_key, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [
            attachment: "attachment",
            origin: "origin",
            signature: "signature",
            status: "status"
          ],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id, record_key: record_key],
      call: {ApifyClient.API.ActorTasks.Runs.Last.KeyValueStore.Records, :get},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/key-value-store/records/#{URI.encode(to_string(record_key), &URI.char_unreserved?/1)}",
      method: :get,
      query: query,
      response: [
        {200, :map},
        {302, :null},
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
  Download records from the default key-value store of an Actor task's last run

  Downloads all records from the default key-value store of the last Actor task run as a ZIP archive.

  This endpoint is a shortcut for getting the last task run's `defaultKeyValueStoreId` and then using the
  [Download key-value store records](https://docs.apify.com/api/v2/key-value-store-records-get) endpoint.

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.
    * `collection`: If specified, only records belonging to a specific collection from the key-value store schema. The key-value store need to have a schema defined for this parameter to work.
      
    * `prefix`: If specified, only records whose key starts with the given prefix are included in the archive.
      
    * `signature`: Signature used for the access.

  """
  @spec list(actor_task_id :: String.t(), opts :: keyword) ::
          {:ok, binary} | {:error, ApifyClient.Error.t()}
  def list(actor_task_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [
            collection: "collection",
            origin: "origin",
            prefix: "prefix",
            signature: "signature",
            status: "status"
          ],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id],
      call: {ApifyClient.API.ActorTasks.Runs.Last.KeyValueStore.Records, :list},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/key-value-store/records",
      method: :get,
      query: query,
      response: [
        {200, {:string, "binary"}},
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
  Set record in the default key-value store of an Actor task's last run

  Stores a value under a specific key in the default key-value store of the last Actor task run.

  This endpoint is a shortcut for getting the last task run's `defaultKeyValueStoreId` and then using the
  [Set key-value store record](https://docs.apify.com/api/v2/key-value-store-record-put) endpoint.

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.

  ## Request Body

  **Content Types**: `*/*`, `application/json`

  """
  @spec update(
          actor_task_id :: String.t(),
          record_key :: String.t(),
          body :: map,
          opts :: keyword
        ) :: {:ok, map} | {:error, ApifyClient.Error.t()}
  def update(actor_task_id, record_key, body, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [origin: "origin", status: "status"], Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id, record_key: record_key, body: body],
      call: {ApifyClient.API.ActorTasks.Runs.Last.KeyValueStore.Records, :update},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/key-value-store/records/#{URI.encode(to_string(record_key), &URI.char_unreserved?/1)}",
      body: body,
      method: :put,
      query: query,
      request: [{"*/*", :map}, {"application/json", :map}],
      response: [
        {201, :map},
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
