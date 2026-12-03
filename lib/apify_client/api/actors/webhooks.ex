defmodule ApifyClient.API.Actors.Webhooks do
  @moduledoc """
  Provides API endpoint related to api/actors/webhooks
  """

  @default_client ApifyClient.Client

  @doc """
  Get list of Actor's webhooks

  Gets the list of webhooks of a specific Actor. The response is a JSON with
  the list of objects, where each object contains basic information about a single webhook.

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
  @spec list(actor_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.ListOfWebhookResourcesResponse.t()}
          | {:error, ApifyClient.Error.t()}
  def list(actor_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [desc: "desc", limit: "limit", offset: "offset"],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_id: actor_id],
      call: {ApifyClient.API.Actors.Webhooks, :list},
      url: "/v2/actors/#{URI.encode(to_string(actor_id), &URI.char_unreserved?/1)}/webhooks",
      method: :get,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.ListOfWebhookResourcesResponse, :t}},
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
