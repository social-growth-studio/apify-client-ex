defmodule ApifyClient.API.WebhookDispatches do
  @moduledoc """
  Provides API endpoints related to api/webhook dispatches
  """

  @default_client ApifyClient.Client

  @doc """
  Get webhook dispatch

  Gets webhook dispatch object with all details.
  """
  @spec get(dispatch_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.WebhookDispatchResponse.t()} | {:error, ApifyClient.Error.t()}
  def get(dispatch_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [dispatch_id: dispatch_id],
      call: {ApifyClient.API.WebhookDispatches, :get},
      url:
        "/v2/webhook-dispatches/#{URI.encode(to_string(dispatch_id), &URI.char_unreserved?/1)}",
      method: :get,
      response: [
        {200, {ApifyClient.Schemas.WebhookDispatchResponse, :t}},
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
  Get list of webhook dispatches

  Gets the list of webhook dispatches that the user have.

  The endpoint supports pagination using the `limit` and `offset` parameters
  and it will not return more than 1000 records.
  By default, the records are sorted by the `createdAt` field in ascending
  order. To sort the records in descending order, use the `desc=1`
  parameter.

  ## Options

    * `offset`: Number of items that should be skipped at the start. The default value is `0`.
      
    * `limit`: Maximum number of items to return. The default value as well as the maximum is `1000`.
      
    * `desc`: If `true` or `1` then the objects are sorted by the `createdAt` field in
      descending order. By default, they are sorted in ascending order.
      

  """
  @spec list(opts :: keyword) ::
          {:ok, ApifyClient.Schemas.ListOfWebhookDispatchesResponse.t()}
          | {:error, ApifyClient.Error.t()}
  def list(opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [desc: "desc", limit: "limit", offset: "offset"],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [],
      call: {ApifyClient.API.WebhookDispatches, :list},
      url: "/v2/webhook-dispatches",
      method: :get,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.ListOfWebhookDispatchesResponse, :t}},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
        {401, {ApifyClient.Schemas.ErrorResponse, :t}},
        {403, {ApifyClient.Schemas.ErrorResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end
end
