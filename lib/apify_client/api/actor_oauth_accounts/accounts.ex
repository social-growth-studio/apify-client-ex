defmodule ApifyClient.API.ActorOauthAccounts.Accounts do
  @moduledoc """
  Provides API endpoint related to api/actor oauth accounts/accounts
  """

  @default_client ApifyClient.Client

  @doc """
  Get list of Actor OAuth accounts

  Gets the accounts you connected through the Actor OAuth connection, including their OAuth tokens. Only accounts
  that finished authorization are returned.

  There are at most 5 accounts per user and connection, so the list is not paginated.

  """
  @spec list(connection_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.ListOfActorOAuthAccountsResponse.t()}
          | {:error, ApifyClient.Error.t()}
  def list(connection_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [connection_id: connection_id],
      call: {ApifyClient.API.ActorOauthAccounts.Accounts, :list},
      url:
        "/v2/actor-oauth-accounts/#{URI.encode(to_string(connection_id), &URI.char_unreserved?/1)}/accounts",
      method: :get,
      response: [
        {200, {ApifyClient.Schemas.ListOfActorOAuthAccountsResponse, :t}},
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
