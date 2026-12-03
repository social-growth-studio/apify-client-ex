# Shared helpers for the smoke scripts in this directory. Not a script itself.
#
# Every script creates its resources under names starting with
# `apify-client-smoke-` and registers their cleanup as soon as they exist
# (`Smoke.defer/2`). Cleanups run in reverse order after the script, also when
# a step fails, so the account is left as it was. If a script is killed before
# it can clean up, `mix run examples/smoke/cleanup.exs` finds the leftovers.

defmodule Smoke do
  @moduledoc false

  alias ApifyClient.Config
  alias ApifyClient.Error

  @prefix "apify-client-smoke-"

  @doc "Prefix of every resource the smoke scripts create."
  def prefix, do: @prefix

  @doc "A unique resource name (lowercase letters, digits and dashes)."
  def unique_name(suffix) do
    "#{@prefix}#{suffix}-#{System.os_time(:second)}-#{System.unique_integer([:positive])}"
  end

  @doc """
  Runs `fun.(config)` as a smoke script: prints the header, runs the deferred
  cleanups afterwards and halts with a non-zero status if anything failed.
  Call it with `__ENV__.file` as `script`. `success` is printed at the end
  when everything passed.
  """
  def run(script, title, fun, success \\ "All checks passed, nothing left behind.") do
    token =
      Enum.find(System.argv(), &(not String.starts_with?(&1, "--"))) ||
        System.get_env("APIFY_TOKEN")

    unless token do
      IO.puts("""
      ❌ No API token. Run with:

          APIFY_TOKEN="your-token" mix run #{Path.relative_to_cwd(script)}
          mix run #{Path.relative_to_cwd(script)} your-token
      """)

      System.halt(1)
    end

    {:ok, _pid} = Agent.start_link(fn -> [] end, name: __MODULE__)
    IO.puts("\n#{String.duplicate("=", 60)}\n#{title}\n#{String.duplicate("=", 60)}")

    result =
      try do
        fun.(Config.new(token: token))
        :ok
      rescue
        exception ->
          IO.puts("\n  ✗ #{Exception.message(exception)}")
          :error
      end

    cleanup_ok? = run_cleanups()

    if result == :ok and cleanup_ok? do
      IO.puts("\n✅ #{success}")
    else
      IO.puts(
        "\n❌ Failed#{unless cleanup_ok?, do: " (some cleanups failed: run examples/smoke/cleanup.exs)"}"
      )

      System.halt(1)
    end
  end

  @doc "Prints a step title."
  def step(title), do: IO.puts("\n▶ #{title}")

  @doc "Prints a passed check, or raises with `message` if `condition` is falsy."
  def check(condition, message) do
    if condition, do: IO.puts("  ✓ #{message}"), else: raise("check failed: #{message}")
  end

  @doc "Prints informational output."
  def info(message), do: IO.puts("    #{message}")

  @doc "Unwraps `{:ok, value}` (or `:ok`); raises with the error otherwise."
  def ok!({:ok, value}, _what), do: value
  def ok!(:ok, _what), do: :ok
  def ok!({:error, %Error{} = error}, what), do: raise("#{what} failed: #{error}")

  @doc """
  Registers a cleanup to run after the script. `fun` returns `:ok`,
  `{:ok, _}` or `{:error, error}`; a not-found error counts as done.
  """
  def defer(label, fun), do: Agent.update(__MODULE__, &[{label, fun} | &1])

  defp run_cleanups do
    cleanups = Agent.get(__MODULE__, & &1)
    if cleanups != [], do: IO.puts("\n▶ Cleaning up")

    Enum.reduce(cleanups, true, fn {label, fun}, all_ok? ->
      case safe_call(fun) do
        result when result == :ok or elem(result, 0) == :ok ->
          IO.puts("  ✓ #{label}")
          all_ok?

        {:error, %Error{type: :not_found_error}} ->
          IO.puts("  ✓ #{label} (already gone)")
          all_ok?

        {:error, error} ->
          IO.puts("  ✗ #{label}: #{error_text(error)}")
          false

        other ->
          IO.puts("  ✗ #{label}: unexpected result #{inspect(other)}")
          false
      end
    end)
  end

  defp error_text(%Error{} = error), do: to_string(error)
  defp error_text(error), do: inspect(error)

  defp safe_call(fun) do
    fun.()
  rescue
    exception -> {:error, Exception.message(exception)}
  end

  @doc """
  Deletes a finished run and its default storages. Runs must be finished to be
  deleted, so this waits for the run first (aborting it if needed).
  """
  def delete_run(run_id, config) do
    alias ApifyClient.API

    with {:ok, run} <- ApifyClient.Runs.get(run_id, config: config),
         {:ok, _run} <- finish(run, config) do
      for delete <- [
            &API.Runs.Dataset.delete/2,
            &API.Runs.KeyValueStore.delete/2,
            &API.Runs.RequestQueue.delete/2
          ] do
        delete.(run_id, config: config)
      end

      API.Runs.delete(run_id, config: config)
    end
  end

  defp finish(run, config) do
    if ApifyClient.Runs.finished?(run) do
      {:ok, run}
    else
      ApifyClient.Runs.abort(run.id, config: config)
      ApifyClient.Runs.wait_for_finish(run.id, config: config, wait_secs: 120)
    end
  end
end
