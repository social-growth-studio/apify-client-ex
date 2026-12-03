defmodule ApifyClient.API.Users.Me.Usage do
  @moduledoc """
  Provides API endpoint related to api/users/me/usage
  """

  @default_client ApifyClient.Client

  @doc """
  Get user's monthly usage

  Returns a complete summary of your usage for the current monthly usage cycle,
  an overall sum, as well as a daily breakdown of usage. It is the same
  information you will see on your account's [Billing > Historical usage page](https://console.apify.com/billing/historical-usage). The information
  includes your use of Actors, compute, data transfer, and storage.

  Using the `date` parameter will show your usage in the monthly usage cycle that
  includes that date.

  ## Options

    * `date`: Date in the YYYY-MM-DD format.

  """
  @spec monthly(opts :: keyword) ::
          {:ok, ApifyClient.Schemas.MonthlyUsageResponse.t()} | {:error, ApifyClient.Error.t()}
  def monthly(opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [date: "date"], Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [],
      call: {ApifyClient.API.Users.Me.Usage, :monthly},
      url: "/v2/users/me/usage/monthly",
      method: :get,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.MonthlyUsageResponse, :t}},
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
