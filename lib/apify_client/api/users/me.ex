defmodule ApifyClient.API.Users.Me do
  @moduledoc """
  Provides API endpoint related to api/users/me
  """

  @default_client ApifyClient.Client

  @doc """
  Get private user data

  Returns information about the current user account, including both public
  and private information.

  The user account is identified by the provided authentication token.

  The fields `plan`, `email` and `profile` are omitted when this endpoint is accessed from Actor run.

  """
  @spec get(opts :: keyword) ::
          {:ok,
           ApifyClient.Schemas.UserPrivateInfoResponse.t()
           | ApifyClient.Schemas.UserProxyInfoResponse.t()}
          | {:error, ApifyClient.Error.t()}
  def get(opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [],
      call: {ApifyClient.API.Users.Me, :get},
      url: "/v2/users/me",
      method: :get,
      response: [
        {200,
         {:union,
          [
            {ApifyClient.Schemas.UserPrivateInfoResponse, :t},
            {ApifyClient.Schemas.UserProxyInfoResponse, :t}
          ]}},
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
