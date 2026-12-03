defmodule ApifyClient.Waiting do
  @moduledoc false

  # Waits for a run or build to reach a terminal status, using the API's
  # `waitForFinish` long poll (at most 60 seconds per request).

  # The API waits at most this long per request.
  @max_server_wait_secs 60
  @default_poll_interval_ms 1000

  @terminal_statuses ~w(SUCCEEDED FAILED ABORTED TIMED-OUT)

  @doc "Whether a run or build `status` is terminal."
  @spec terminal?(String.t() | nil) :: boolean
  def terminal?(status), do: status in @terminal_statuses

  @doc """
  Calls `fetch.(wait_secs)` until the returned job has a terminal status or
  `:wait_secs` (in `opts`) has passed, and returns the last job.

  `fetch` must pass `wait_secs` to the API as `wait_for_finish`.
  """
  @spec wait((non_neg_integer -> {:ok, job} | {:error, term}), keyword) ::
          {:ok, job} | {:error, term}
        when job: %{status: String.t() | nil}
  def wait(fetch, opts) do
    deadline =
      case Keyword.get(opts, :wait_secs) do
        nil -> :infinity
        secs -> System.monotonic_time(:millisecond) + secs * 1000
      end

    interval = Keyword.get(opts, :poll_interval_ms, @default_poll_interval_ms)
    loop(fetch, deadline, interval)
  end

  defp loop(fetch, deadline, interval) do
    started = System.monotonic_time(:millisecond)

    with {:ok, job} <- fetch.(server_wait_secs(deadline)) do
      if terminal?(job.status) or server_wait_secs(deadline) == 0 do
        {:ok, job}
      else
        throttle(started, interval)
        loop(fetch, deadline, interval)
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
