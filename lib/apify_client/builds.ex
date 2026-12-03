defmodule ApifyClient.Builds do
  @moduledoc """
  Actor builds: fetch, wait for and abort them.

      {:ok, build} = ApifyClient.Actors.build("jane/my-actor", "0.1")
      {:ok, build} = ApifyClient.Builds.wait_for_finish(build.id, wait_secs: 600)
      ApifyClient.Builds.succeeded?(build)

  Functions take the connection options described in `ApifyClient.Client`
  (`:token`, `:config`, ...) next to their own. For everything else about
  builds, see `ApifyClient.API.Builds` and `ApifyClient.API.Actors.Builds`.
  """

  alias ApifyClient.API
  alias ApifyClient.Client
  alias ApifyClient.Error
  alias ApifyClient.Schemas.Build
  alias ApifyClient.Waiting

  @doc """
  Gets a build.

  ## Options

    * `:wait_for_finish` - seconds (at most 60) the API waits for the build to
      finish before responding
  """
  @spec get(String.t(), keyword) :: {:ok, Build.t()} | {:error, Error.t()}
  def get(build_id, opts \\ []), do: API.Builds.get(build_id, opts)

  @doc """
  Waits until the build reaches a terminal status (`SUCCEEDED`, `FAILED`,
  `ABORTED`, `TIMED-OUT`) and returns it.

  ## Options

    * `:wait_secs` - stop waiting after this many seconds and return the build
      as it is then; check it with `finished?/1`. Default: wait as long as it
      takes.
    * `:poll_interval_ms` - minimum time between two requests, in case the API
      answers before the build finishes without holding the request (default: 1000)
  """
  @spec wait_for_finish(String.t(), keyword) :: {:ok, Build.t()} | {:error, Error.t()}
  def wait_for_finish(build_id, opts \\ []) do
    connection_opts = Client.connection_opts(opts)
    Waiting.wait(&API.Builds.get(build_id, [wait_for_finish: &1] ++ connection_opts), opts)
  end

  @doc "Aborts a build."
  @spec abort(String.t(), keyword) :: {:ok, Build.t()} | {:error, Error.t()}
  def abort(build_id, opts \\ []), do: API.Builds.abort(build_id, opts)

  @doc "Whether the build has reached a terminal status."
  @spec finished?(Build.t()) :: boolean
  def finished?(%Build{status: status}), do: Waiting.terminal?(status)

  @doc "Whether the build finished successfully."
  @spec succeeded?(Build.t()) :: boolean
  def succeeded?(%Build{status: status}), do: status == "SUCCEEDED"
end
