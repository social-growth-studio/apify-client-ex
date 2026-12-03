defmodule ApifyClient.API.Logs do
  @moduledoc """
  Provides API endpoint related to api/logs
  """

  @default_client ApifyClient.Client

  @doc """
  Get Actor build or run log

  Retrieves logs for a specific Actor build or run.

  ## Options

    * `stream`: If `true` or `1` then the logs will be streamed as long as the run or build is running.
      
    * `download`: If `true` or `1` then the web browser will download the log file rather than open it in a tab.
      
    * `raw`: If `true` or `1`, the logs will be kept verbatim. By default, the API removes
      ANSI escape codes from the logs, keeping only printable characters.
      

  """
  @spec get(build_or_run_id :: String.t(), opts :: keyword) ::
          {:ok, String.t()} | {:error, ApifyClient.Error.t()}
  def get(build_or_run_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [download: "download", raw: "raw", stream: "stream"],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [build_or_run_id: build_or_run_id],
      call: {ApifyClient.API.Logs, :get},
      url: "/v2/logs/#{URI.encode(to_string(build_or_run_id), &URI.char_unreserved?/1)}",
      method: :get,
      query: query,
      response: [
        {200, :string},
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
