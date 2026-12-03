defmodule ApifyClient.API.Actors.OauthConnections do
  @moduledoc """
  Provides API endpoint related to api/actors/oauth connections
  """

  @default_client ApifyClient.Client

  @doc """
  Get list of Actor OAuth connections

  Gets the OAuth connections configured on the Actor. Each connection defines an OAuth provider that users of the
  Actor can connect their accounts through. Only public credential fields are returned, never the client secret.

  An Actor has at most 5 connections, so the list is not paginated.

  You need read access to the Actor.

  """
  @spec list(actor_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.ListOfActorOAuthConnectionsResponse.t()}
          | {:error, ApifyClient.Error.t()}
  def list(actor_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [actor_id: actor_id],
      call: {ApifyClient.API.Actors.OauthConnections, :list},
      url:
        "/v2/actors/#{URI.encode(to_string(actor_id), &URI.char_unreserved?/1)}/oauth-connections",
      method: :get,
      response: [
        {200, {ApifyClient.Schemas.ListOfActorOAuthConnectionsResponse, :t}},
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
