defmodule ApifyClient.API.Users.Limits do
  @moduledoc """
  Provides API endpoints related to api/users/limits
  """

  @default_client ApifyClient.Client

  @doc """
  Get user's limits by ID

  Returns the same summary of limits as [Get user's limits](https://docs.apify.com/api/v2/users-me-limits-get), for an account given by
  its ID or username.

  You can only access your own account, or the organization your API token belongs to. API tokens with
  limited permissions can't use this endpoint.

  """
  @spec get(user_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.AccountLimits.t()} | {:error, ApifyClient.Error.t()}
  def get(user_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [user_id: user_id],
      call: {ApifyClient.API.Users.Limits, :get},
      url: "/v2/users/#{URI.encode(to_string(user_id), &URI.char_unreserved?/1)}/limits",
      method: :get,
      response: [
        {200, {ApifyClient.Schemas.AccountLimitsResponse, :t}},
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
  Update user's limits by ID

  Updates the same limits as [Update user's limits](https://docs.apify.com/api/v2/users-me-limits-put), for an account given by its ID
  or username.

  You can only access your own account, or the organization your API token belongs to. API tokens with
  limited permissions can't use this endpoint.
  For an organization, you also need the permission to manage the organization.

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec update(
          user_id :: String.t(),
          body :: map | ApifyClient.Schemas.UpdateLimitsRequest.t(),
          opts :: keyword
        ) :: {:ok, map | nil} | {:error, ApifyClient.Error.t()}
  def update(user_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [user_id: user_id, body: body],
      call: {ApifyClient.API.Users.Limits, :update},
      url: "/v2/users/#{URI.encode(to_string(user_id), &URI.char_unreserved?/1)}/limits",
      body: body,
      method: :put,
      request: [{"application/json", {ApifyClient.Schemas.UpdateLimitsRequest, :t}}],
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
