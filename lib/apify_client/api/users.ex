defmodule ApifyClient.API.Users do
  @moduledoc """
  Provides API endpoint related to api/users
  """

  @default_client ApifyClient.Client

  @doc """
  Get public user data

  Returns public information about a specific user account, similar to what
  can be seen on public profile pages (e.g. https://apify.com/apify).

  This operation requires no authentication token.

  When the request is authenticated with an API token of the requested user account, or with a token
  that impersonates it, the response also contains the private information, the same as in
  [Get private user data](https://docs.apify.com/api/v2/users-me-get). Tokens with limited permissions never receive it.

  """
  @spec get(user_id :: String.t(), opts :: keyword) ::
          {:ok,
           ApifyClient.Schemas.UserPrivateInfoResponse.t()
           | ApifyClient.Schemas.UserProxyInfoResponse.t()
           | ApifyClient.Schemas.UserPublicInfoResponse.t()}
          | {:error, ApifyClient.Error.t()}
  def get(user_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [user_id: user_id],
      call: {ApifyClient.API.Users, :get},
      url: "/v2/users/#{URI.encode(to_string(user_id), &URI.char_unreserved?/1)}",
      method: :get,
      response: [
        {200,
         {:union,
          [
            {ApifyClient.Schemas.UserPrivateInfoResponse, :t},
            {ApifyClient.Schemas.UserProxyInfoResponse, :t},
            {ApifyClient.Schemas.UserPublicInfoResponse, :t}
          ]}},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
        {401, {ApifyClient.Schemas.ErrorResponse, :t}},
        {404, {ApifyClient.Schemas.ErrorResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end
end
