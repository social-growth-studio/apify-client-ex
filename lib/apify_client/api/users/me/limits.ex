defmodule ApifyClient.API.Users.Me.Limits do
  @moduledoc """
  Provides API endpoints related to api/users/me/limits
  """

  @default_client ApifyClient.Client

  @doc """
  Get user's limits

  Returns a complete summary of your account's limits. It is the same
  information you will see on your account's [Limits page](https://console.apify.com/billing#/limits). The returned data
  includes the current usage cycle, a summary of your limits, and your current usage.

  """
  @spec get(opts :: keyword) ::
          {:ok, ApifyClient.Schemas.AccountLimits.t()} | {:error, ApifyClient.Error.t()}
  def get(opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [],
      call: {ApifyClient.API.Users.Me.Limits, :get},
      url: "/v2/users/me/limits",
      method: :get,
      response: [
        {200, {ApifyClient.Schemas.AccountLimitsResponse, :t}},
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
  Update user's limits

  Updates the account's limits manageable on your account's [Limits page](https://console.apify.com/billing#/limits).
  Specifically the: `maxMonthlyUsageUsd` and `dataRetentionDays` limits (see request body schema for more details).

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec update(body :: map | ApifyClient.Schemas.UpdateLimitsRequest.t(), opts :: keyword) ::
          {:ok, map | nil} | {:error, ApifyClient.Error.t()}
  def update(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {ApifyClient.API.Users.Me.Limits, :update},
      url: "/v2/users/me/limits",
      body: body,
      method: :put,
      request: [{"application/json", {ApifyClient.Schemas.UpdateLimitsRequest, :t}}],
      response: [
        {201, :map},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
        {401, {ApifyClient.Schemas.ErrorResponse, :t}},
        {403, {ApifyClient.Schemas.ErrorResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {413, {ApifyClient.Schemas.ErrorResponse, :t}},
        {415, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end
end
