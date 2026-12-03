defmodule ApifyClient.API.ActorTasks.Runs.Last.KeyValueStore.Keys do
  @moduledoc """
  Provides API endpoint related to api/actor tasks/runs/last/key value store/keys
  """

  @default_client ApifyClient.Client

  @doc """
  Get list of keys in the default key-value store of an Actor task's last run

  Returns a list of keys for the default key-value store of the last Actor task run.

  This endpoint is a shortcut for getting the last task run's `defaultKeyValueStoreId` and then using the
  [Get list of key-value store keys](https://docs.apify.com/api/v2/key-value-store-keys-get) endpoint.

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.
    * `exclusive_start_key`: All keys up to this one (including) are skipped from the result.
    * `limit`: Number of keys to be returned.
    * `collection`: Limit the results to keys that belong to a specific collection from the key-value store schema. The key-value store need to have a schema defined for this parameter to work.
    * `prefix`: Limit the results to keys that start with a specific prefix.
    * `signature`: Signature used for the access.

  """
  @spec list(actor_task_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.ListOfKeysResponse.t()} | {:error, ApifyClient.Error.t()}
  def list(actor_task_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [
            collection: "collection",
            exclusive_start_key: "exclusiveStartKey",
            limit: "limit",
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
      call: {ApifyClient.API.ActorTasks.Runs.Last.KeyValueStore.Keys, :list},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/key-value-store/keys",
      method: :get,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.ListOfKeysResponse, :t}},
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
