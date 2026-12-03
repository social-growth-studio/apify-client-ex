defmodule ApifyClient.Runs do
  @moduledoc """
  Actor runs: fetch, wait for and abort them.

  Functions take the connection options described in `ApifyClient.Client`
  (`:token`, `:config`, ...) next to their own. For everything else about runs,
  see `ApifyClient.API.Runs`.

      {:ok, run} = ApifyClient.Actors.start("apify/web-scraper", input)
      {:ok, run} = ApifyClient.Runs.wait_for_finish(run.id, wait_secs: 600)

      if ApifyClient.Runs.finished?(run) do
        {:ok, items} = ApifyClient.Datasets.list_items(run.default_dataset_id)
      end
  """

  alias ApifyClient.API
  alias ApifyClient.Client
  alias ApifyClient.Error
  alias ApifyClient.Schemas.Run
  alias ApifyClient.Waiting

  @doc """
  Gets a run.

  ## Options

    * `:wait_for_finish` - seconds (at most 60) the API waits for the run to
      finish before responding
  """
  @spec get(String.t(), keyword) :: {:ok, Run.t()} | {:error, Error.t()}
  def get(run_id, opts \\ []), do: API.Runs.get(run_id, opts)

  @doc """
  Waits until the run reaches a terminal status (`SUCCEEDED`, `FAILED`,
  `ABORTED`, `TIMED-OUT`) and returns it.

  The API holds each request open for up to 60 seconds, so this doesn't poll in
  a tight loop.

  ## Options

    * `:wait_secs` - stop waiting after this many seconds and return the run as
      it is then; check it with `finished?/1`. Default: wait as long as it takes.
    * `:poll_interval_ms` - minimum time between two requests, in case the API
      answers before the run finishes without holding the request (default: 1000)
  """
  @spec wait_for_finish(String.t(), keyword) :: {:ok, Run.t()} | {:error, Error.t()}
  def wait_for_finish(run_id, opts \\ []) do
    connection_opts = Client.connection_opts(opts)
    Waiting.wait(&API.Runs.get(run_id, [wait_for_finish: &1] ++ connection_opts), opts)
  end

  @doc """
  Aborts a run.

  ## Options

    * `:gracefully` - let the run finish its current work and persist its state
      before stopping (it gets the `aborting` event and 30 seconds)
  """
  @spec abort(String.t(), keyword) :: {:ok, Run.t()} | {:error, Error.t()}
  def abort(run_id, opts \\ []), do: API.Runs.abort(run_id, opts)

  @doc "Whether the run has reached a terminal status."
  @spec finished?(Run.t()) :: boolean
  def finished?(%Run{status: status}), do: Waiting.terminal?(status)

  @doc "Whether the run finished successfully."
  @spec succeeded?(Run.t()) :: boolean
  def succeeded?(%Run{status: status}), do: status == "SUCCEEDED"
end
