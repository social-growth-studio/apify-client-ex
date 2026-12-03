defmodule ApifyClient.API.BrowserInfo do
  @moduledoc """
  Provides API endpoints related to api/browser info
  """

  @default_client ApifyClient.Client

  @doc """
  Get browser info (DELETE)

  Returns information about the HTTP request, including the client IP address,
  country code, request headers, and body length.

  This endpoint is designed for proxy testing. It accepts any HTTP method so you
  can verify that your proxy correctly forwards requests of any type and that
  client IP addresses are anonymized.

  ## Options

    * `skip_headers`: If `true` or `1`, the response omits the `headers` field.
    * `raw_headers`: If `true` or `1`, the response includes the `rawHeaders` field with the raw request headers.

  """
  @spec delete(opts :: keyword) ::
          {:ok, ApifyClient.Schemas.BrowserInfoResponse.t()} | {:error, ApifyClient.Error.t()}
  def delete(opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [raw_headers: "rawHeaders", skip_headers: "skipHeaders"],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [],
      call: {ApifyClient.API.BrowserInfo, :delete},
      url: "/v2/browser-info",
      method: :delete,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.BrowserInfoResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get browser info

  Returns information about the HTTP request, including the client IP address,
  country code, request headers, and body length.

  This endpoint is designed for proxy testing. It accepts any HTTP method so you
  can verify that your proxy correctly forwards requests of any type and that
  client IP addresses are anonymized.

  ## Options

    * `skip_headers`: If `true` or `1`, the response omits the `headers` field.
    * `raw_headers`: If `true` or `1`, the response includes the `rawHeaders` field with the raw request headers.

  """
  @spec get(opts :: keyword) ::
          {:ok, ApifyClient.Schemas.BrowserInfoResponse.t()} | {:error, ApifyClient.Error.t()}
  def get(opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [raw_headers: "rawHeaders", skip_headers: "skipHeaders"],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [],
      call: {ApifyClient.API.BrowserInfo, :get},
      url: "/v2/browser-info",
      method: :get,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.BrowserInfoResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get browser info (PUT)

  Returns information about the HTTP request, including the client IP address,
  country code, request headers, and body length.

  This endpoint is designed for proxy testing. It accepts any HTTP method so you
  can verify that your proxy correctly forwards requests of any type and that
  client IP addresses are anonymized.

  ## Options

    * `skip_headers`: If `true` or `1`, the response omits the `headers` field.
    * `raw_headers`: If `true` or `1`, the response includes the `rawHeaders` field with the raw request headers.

  """
  @spec update(opts :: keyword) ::
          {:ok, ApifyClient.Schemas.BrowserInfoResponse.t()} | {:error, ApifyClient.Error.t()}
  def update(opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [raw_headers: "rawHeaders", skip_headers: "skipHeaders"],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [],
      call: {ApifyClient.API.BrowserInfo, :update},
      url: "/v2/browser-info",
      method: :put,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.BrowserInfoResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end
end
