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

  @terminal_statuses ~w(SUCCEEDED FAILED ABORTED TIMED-OUT)

  # The API waits at most this long per request (`waitForFinish`).
  @max_server_wait_secs 60
  @min_poll_interval_ms 1000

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
    deadline =
      case Keyword.get(opts, :wait_secs) do
        nil -> :infinity
        secs -> System.monotonic_time(:millisecond) + secs * 1000
      end

    interval = Keyword.get(opts, :poll_interval_ms, @min_poll_interval_ms)
    wait(run_id, deadline, interval, Client.connection_opts(opts))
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
  def finished?(%Run{status: status}), do: status in @terminal_statuses

  @doc "Whether the run finished successfully."
  @spec succeeded?(Run.t()) :: boolean
  def succeeded?(%Run{status: status}), do: status == "SUCCEEDED"

  defp wait(run_id, deadline, interval, opts) do
    started = System.monotonic_time(:millisecond)
    wait_secs = server_wait_secs(deadline)

    with {:ok, run} <- API.Runs.get(run_id, Keyword.put(opts, :wait_for_finish, wait_secs)) do
      if finished?(run) or server_wait_secs(deadline) == 0 do
        {:ok, run}
      else
        throttle(started, interval)
        wait(run_id, deadline, interval, opts)
      end
    end
  end

  # The API normally holds the request open; don't spin if it didn't.
  defp throttle(started, interval) do
    elapsed = System.monotonic_time(:millisecond) - started
    if elapsed < interval, do: Process.sleep(interval - elapsed)
  end

  defp server_wait_secs(:infinity), do: @max_server_wait_secs

  defp server_wait_secs(deadline) do
    remaining_ms = deadline - System.monotonic_time(:millisecond)
    remaining_ms |> div(1000) |> max(0) |> min(@max_server_wait_secs)
  end
end
