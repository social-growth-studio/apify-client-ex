defmodule ApifyClient.API.Webhooks do
  @moduledoc """
  Provides API endpoints related to api/webhooks
  """

  @default_client ApifyClient.Client

  @doc """
  Create webhook

  Creates a new webhook with settings provided by the webhook object passed as
  JSON in the payload.
  The response is the created webhook object.

  To avoid duplicating a webhook, use the `idempotencyKey` parameter in the
  request body.
  Multiple calls to create a webhook with the same `idempotencyKey` will only
  create the webhook with the first call and return the existing webhook on
  subsequent calls.
  Idempotency keys must be unique, so use a UUID or another random string with
  enough entropy.

  To assign the new webhook to an Actor or task, the request body must contain
  `requestUrl`, `eventTypes`, and `condition` properties.

  * `requestUrl` is the webhook's target URL, to which data is sent as a POST
  request with a JSON payload.
  * `eventTypes` is a list of events that will trigger the webhook, e.g. when
  the Actor run succeeds.
  * `condition` should be an object containing the ID of the Actor or task to
  which the webhook will be assigned.
  * `payloadTemplate` is a JSON-like string, whose syntax is extended with the
  use of variables.
  * `headersTemplate` is a JSON-like string, whose syntax is extended with the
  use of variables. Following values will be re-written to defaults: "host",
  "Content-Type", "X-Apify-Webhook", "X-Apify-Webhook-Dispatch-Id",
  "X-Apify-Request-Origin"
  * `description` is an optional string.
  * `shouldInterpolateStrings` is a boolean indicating whether to interpolate
  variables contained inside strings in the `payloadTemplate`

  ```
      "isAdHoc" : false,
      "requestUrl" : "https://example.com",
      "eventTypes" : [
          "ACTOR.RUN.SUCCEEDED",
          "ACTOR.RUN.ABORTED"
      ],
      "condition" : {
          "actorId": "5sTMwDQywwsLzKRRh",
          "actorTaskId" : "W9bs9JE9v7wprjAnJ"
      },
      "payloadTemplate": "",
      "headersTemplate": "",
      "description": "my awesome webhook",
      "shouldInterpolateStrings": false,
  ```

  **Important**: The request must specify the `Content-Type: application/json`
  HTTP header.

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec create(body :: ApifyClient.Schemas.CreateWebhookRequest.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.WebhookResponse.t()} | {:error, ApifyClient.Error.t()}
  def create(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {ApifyClient.API.Webhooks, :create},
      url: "/v2/webhooks",
      body: body,
      method: :post,
      request: [{"application/json", {ApifyClient.Schemas.CreateWebhookRequest, :t}}],
      response: [
        {201, {ApifyClient.Schemas.WebhookResponse, :t}},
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

  @doc """
  Delete webhook

  Deletes a webhook.
  """
  @spec delete(webhook_id :: String.t(), opts :: keyword) ::
          {:ok, map} | {:error, ApifyClient.Error.t()}
  def delete(webhook_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [webhook_id: webhook_id],
      call: {ApifyClient.API.Webhooks, :delete},
      url: "/v2/webhooks/#{URI.encode(to_string(webhook_id), &URI.char_unreserved?/1)}",
      method: :delete,
      response: [
        {204, :map},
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
  Get webhook

  Gets webhook object with all details.
  """
  @spec get(webhook_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.WebhookResponse.t()} | {:error, ApifyClient.Error.t()}
  def get(webhook_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [webhook_id: webhook_id],
      call: {ApifyClient.API.Webhooks, :get},
      url: "/v2/webhooks/#{URI.encode(to_string(webhook_id), &URI.char_unreserved?/1)}",
      method: :get,
      response: [
        {200, {ApifyClient.Schemas.WebhookResponse, :t}},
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
  Get list of webhooks

  Gets the list of webhooks that the user created.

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
          {:ok, ApifyClient.Schemas.ListOfWebhooksResponse.t()} | {:error, ApifyClient.Error.t()}
  def list(opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [desc: "desc", limit: "limit", offset: "offset"],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [],
      call: {ApifyClient.API.Webhooks, :list},
      url: "/v2/webhooks",
      method: :get,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.ListOfWebhooksResponse, :t}},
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
  Test webhook

  Tests a webhook. Creates a webhook dispatch with a dummy payload.
  """
  @spec test(webhook_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.WebhookDispatchResponse.t()} | {:error, ApifyClient.Error.t()}
  def test webhook_id, opts \\ [] do
    client = opts[:client] || @default_client

    client.request(%{
      args: [webhook_id: webhook_id],
      call: {ApifyClient.API.Webhooks, :test},
      url: "/v2/webhooks/#{URI.encode(to_string(webhook_id), &URI.char_unreserved?/1)}/test",
      method: :post,
      response: [
        {201, {ApifyClient.Schemas.WebhookDispatchResponse, :t}},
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
  Update webhook

  Updates a webhook using values specified by a webhook object passed as JSON
  in the POST payload.
  If the object does not define a specific property, its value will not be
  updated.

  The response is the full webhook object as returned by the
  [Get webhook](https://docs.apify.com/api/v2/webhook-get) endpoint.

  The request needs to specify the `Content-Type: application/json` HTTP
  header!

  When providing your API authentication token, we recommend using the
  request's `Authorization` header, rather than the URL.
  For details, see [Authentication](https://docs.apify.com/api/v2#authentication).

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec update(
          webhook_id :: String.t(),
          body :: ApifyClient.Schemas.UpdateWebhookRequest.t(),
          opts :: keyword
        ) :: {:ok, ApifyClient.Schemas.WebhookResponse.t()} | {:error, ApifyClient.Error.t()}
  def update(webhook_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [webhook_id: webhook_id, body: body],
      call: {ApifyClient.API.Webhooks, :update},
      url: "/v2/webhooks/#{URI.encode(to_string(webhook_id), &URI.char_unreserved?/1)}",
      body: body,
      method: :put,
      request: [{"application/json", {ApifyClient.Schemas.UpdateWebhookRequest, :t}}],
      response: [
        {200, {ApifyClient.Schemas.WebhookResponse, :t}},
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
