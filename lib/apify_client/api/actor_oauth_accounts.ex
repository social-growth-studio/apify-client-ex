defmodule ApifyClient.API.ActorOauthAccounts do
  @moduledoc """
  Provides API endpoint related to api/actor oauth accounts
  """

  @default_client ApifyClient.Client

  @doc """
  Get Actor OAuth account

  Gets an account connected through an Actor OAuth connection, including its OAuth tokens.

  This endpoint only accepts the API token of an Actor run (the `APIFY_TOKEN` environment variable of the run).
  The run must belong to the Actor that the account's OAuth connection is configured on, and the account must
  belong to the user the run's token acts for. Any other token gets a `403` error.

  """
  @spec get(account_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.ActorOAuthAccountResponse.t()}
          | {:error, ApifyClient.Error.t()}
  def get(account_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [account_id: account_id],
      call: {ApifyClient.API.ActorOauthAccounts, :get},
      url:
        "/v2/actor-oauth-accounts/#{URI.encode(to_string(account_id), &URI.char_unreserved?/1)}",
      method: :get,
      response: [
        {200, {ApifyClient.Schemas.ActorOAuthAccountResponse, :t}},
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
