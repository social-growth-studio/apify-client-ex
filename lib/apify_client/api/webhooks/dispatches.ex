defmodule ApifyClient.API.Webhooks.Dispatches do
  @moduledoc """
  Provides API endpoint related to api/webhooks/dispatches
  """

  @default_client ApifyClient.Client

  @doc """
  Get list of webhook's dispatches

  Gets a given webhook's list of dispatches.

  ## Options

    * `offset`: Number of items that should be skipped at the start. The default value is `0`.
      
    * `limit`: Maximum number of items to return. The default value as well as the maximum is `1000`.
      
    * `desc`: If `true` or `1` then the objects are sorted by the `createdAt` field in
      descending order. By default, they are sorted in ascending order.
      

  """
  @spec list(webhook_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.ListOfWebhookDispatchesResponse.t()}
          | {:error, ApifyClient.Error.t()}
  def list(webhook_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [desc: "desc", limit: "limit", offset: "offset"],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [webhook_id: webhook_id],
      call: {ApifyClient.API.Webhooks.Dispatches, :list},
      url:
        "/v2/webhooks/#{URI.encode(to_string(webhook_id), &URI.char_unreserved?/1)}/dispatches",
      method: :get,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.ListOfWebhookDispatchesResponse, :t}},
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
