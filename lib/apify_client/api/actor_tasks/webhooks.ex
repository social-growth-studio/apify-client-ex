defmodule ApifyClient.API.ActorTasks.Webhooks do
  @moduledoc """
  Provides API endpoint related to api/actor tasks/webhooks
  """

  @default_client ApifyClient.Client

  @type list_200_json_resp :: %{
          data: ApifyClient.API.ActorTasks.Webhooks.list_200_json_resp_data()
        }

  @type list_200_json_resp_data :: %{
          count: integer | nil,
          desc: boolean | nil,
          items: [ApifyClient.Schemas.WebhookResource.t()] | nil,
          limit: integer | nil,
          offset: integer | nil,
          total: integer | nil
        }

  @doc """
  Get list of Actor task's webhooks

  Gets the list of webhooks of a specific Actor task. The response is a JSON
  with the list of objects, where each object contains basic information about a single webhook.

  The endpoint supports pagination using the `limit` and `offset` parameters
  and it will not return more than 1000 records.

  By default, the records are sorted by the `createdAt` field in ascending
  order, to sort the records in descending order, use the `desc=1` parameter.

  ## Options

    * `offset`: Number of items that should be skipped at the start. The default value is `0`.
      
    * `limit`: Maximum number of items to return. The default value as well as the maximum is `1000`.
      
    * `desc`: If `true` or `1` then the objects are sorted by the `createdAt` field in
      descending order. By default, they are sorted in ascending order.
      

  """
  @spec list(actor_task_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.API.ActorTasks.Webhooks.list_200_json_resp()}
          | {:error, ApifyClient.Error.t()}
  def list(actor_task_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [desc: "desc", limit: "limit", offset: "offset"],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id],
      call: {ApifyClient.API.ActorTasks.Webhooks, :list},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/webhooks",
      method: :get,
      query: query,
      response: [
        {200, {ApifyClient.API.ActorTasks.Webhooks, :list_200_json_resp}},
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

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(:list_200_json_resp) do
    [data: {ApifyClient.API.ActorTasks.Webhooks, :list_200_json_resp_data}]
  end

  def __fields__(:list_200_json_resp_data) do
    [
      count: :integer,
      desc: :boolean,
      items: [{ApifyClient.Schemas.WebhookResource, :t}],
      limit: :integer,
      offset: :integer,
      total: :integer
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(:list_200_json_resp) do
    [data: "data"]
  end

  def __json_names__(:list_200_json_resp_data) do
    [
      count: "count",
      desc: "desc",
      items: "items",
      limit: "limit",
      offset: "offset",
      total: "total"
    ]
  end
end
