defmodule ApifyClient.API.Users.Usage do
  @moduledoc """
  Provides API endpoint related to api/users/usage
  """

  @default_client ApifyClient.Client

  @doc """
  Get user's monthly usage by ID

  Returns the same summary of monthly usage as [Get user's monthly usage](https://docs.apify.com/api/v2/users-me-usage-monthly-get),
  for an account given by its ID or username.

  You can only access your own account, or the organization your API token belongs to. API tokens with
  limited permissions can't use this endpoint.

  Using the `date` parameter will show the usage in the monthly usage cycle that
  includes that date.

  ## Options

    * `date`: Date in the YYYY-MM-DD format.

  """
  @spec monthly(user_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.MonthlyUsageResponse.t()} | {:error, ApifyClient.Error.t()}
  def monthly(user_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [date: "date"], Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [user_id: user_id],
      call: {ApifyClient.API.Users.Usage, :monthly},
      url: "/v2/users/#{URI.encode(to_string(user_id), &URI.char_unreserved?/1)}/usage/monthly",
      method: :get,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.MonthlyUsageResponse, :t}},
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
