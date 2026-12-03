defmodule ApifyClient.Logs do
  @moduledoc """
  Logs of Actor runs and builds.

      {:ok, log} = ApifyClient.Logs.get(run.id)

      # Follow a running Actor's log
      {:ok, stream} = ApifyClient.Logs.stream(run.id)
      Enum.each(stream, &IO.write/1)

  Functions take the connection options described in `ApifyClient.Client`
  (`:token`, `:config`, ...) next to their own.
  """

  alias ApifyClient.API
  alias ApifyClient.Client
  alias ApifyClient.Error

  @doc """
  Gets the log of a run or build as text.

  ## Options

    * `:raw` - keep the log verbatim (by default the API removes ANSI escape codes)
  """
  @spec get(String.t(), keyword) :: {:ok, String.t()} | {:error, Error.t()}
  def get(build_or_run_id, opts \\ []), do: API.Logs.get(build_or_run_id, opts)

  @doc """
  Streams the log of a run or build as binary chunks, for as long as it is
  running.

  The request is made right away, so a missing run comes back as an error. The
  returned stream must be consumed by the calling process (the chunks arrive in
  its mailbox).

  ## Options

    * `:raw` - keep the log verbatim (by default the API removes ANSI escape codes)
  """
  @spec stream(String.t(), keyword) :: {:ok, Enumerable.t()} | {:error, Error.t()}
  def stream(build_or_run_id, opts \\ []) do
    query = [{"stream", true} | for({:raw, raw} <- Keyword.take(opts, [:raw]), do: {"raw", raw})]

    Client.stream(%{
      method: :get,
      url: "/v2/logs/#{URI.encode(build_or_run_id, &URI.char_unreserved?/1)}",
      query: query,
      opts: opts
    })
  end
end
