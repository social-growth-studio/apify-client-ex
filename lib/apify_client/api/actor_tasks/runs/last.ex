defmodule ApifyClient.API.ActorTasks.Runs.Last do
  @moduledoc """
  Provides API endpoints related to api/actor tasks/runs/last
  """

  @default_client ApifyClient.Client

  @doc """
  Abort last run of an Actor task

  Aborts the last run of the specified Actor task and returns an object that
  contains all the details about the run.

  This endpoint is a shortcut for [Abort Actor run](https://docs.apify.com/api/v2/actor-run-abort-post)
  on the Actor task's last run. Only runs that are starting or running are aborted.
  For runs with status `FINISHED`, `FAILED`, `ABORTING` and `TIMED-OUT` this call
  does nothing.

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.
    * `gracefully`: If true passed, the Actor run will abort gracefully.
      It will send `aborting` and `persistState` event into run and force-stop the run after 30 seconds.
      It is helpful in cases where you plan to resurrect the run later.
      

  """
  @spec abort(actor_task_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.RunResponse.t()} | {:error, ApifyClient.Error.t()}
  def abort(actor_task_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [gracefully: "gracefully", origin: "origin", status: "status"],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id],
      call: {ApifyClient.API.ActorTasks.Runs.Last, :abort},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/abort",
      method: :post,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.RunResponse, :t}},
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

  @type get_200_json_resp :: %{data: ApifyClient.Schemas.Run.t()}

  @doc """
  Get last run of an Actor task

  This is not a single endpoint, but an entire group of endpoints that lets you to
  retrieve and manage the last run of given actor task or any of its default storages.
  All the endpoints require an authentication token.

  The base path represents the last actor task run object is:

  `/v2/actor-tasks/{actorTaskId}/runs/last{?token,status,origin}`

  Using the `status` query parameter you can ensure to only get a run with a certain status
  (e.g. `status=SUCCEEDED`). Similarly, the `origin` query parameter filters runs by the means
  by which they were started (e.g. `origin=API`). The output of this endpoint and other query
  parameters are the same as in the [Get Actor run](https://docs.apify.com/api/v2/actor-run-get) endpoint.

  ##### Convenience endpoints for last Actor task run

  * [Last Actor task run's default dataset](https://docs.apify.com/api/v2/last-actor-task-runs-default-dataset)

  * [Last Actor task run's default key-value store](https://docs.apify.com/api/v2/last-actor-task-runs-default-key-value-store)

  * [Last Actor task run's default request queue](https://docs.apify.com/api/v2/last-actor-task-runs-default-request-queue)

  * [Last Actor task run's log](https://docs.apify.com/api/v2/last-actor-task-runs-log)

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.
    * `wait_for_finish`: The maximum number of seconds the server waits for the run to finish. By
      default it is `0`, the maximum value is `60`. <!-- MAX_ACTOR_JOB_ASYNC_WAIT_SECS -->
      If the run finishes in time then the returned run object will have a terminal status (e.g. `SUCCEEDED`),
      otherwise it will have a transitional status (e.g. `RUNNING`).
      

  """
  @spec get(actor_task_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.API.ActorTasks.Runs.Last.get_200_json_resp()}
          | {:error, ApifyClient.Error.t()}
  def get(actor_task_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [origin: "origin", status: "status", wait_for_finish: "waitForFinish"],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id],
      call: {ApifyClient.API.ActorTasks.Runs.Last, :get},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last",
      method: :get,
      query: query,
      response: [
        {200, {ApifyClient.API.ActorTasks.Runs.Last, :get_200_json_resp}},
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

  @doc """
  Get log of an Actor task's last run

  Retrieves last Actor task run's logs.

  This endpoint is a shortcut for getting last Actor task run's log. Same as [Get Actor build or run log](https://docs.apify.com/api/v2/log-get) endpoint.

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.
    * `stream`: If `true` or `1` then the logs will be streamed as long as the run or build is running.
      
    * `download`: If `true` or `1` then the web browser will download the log file rather than open it in a tab.
      
    * `raw`: If `true` or `1`, the logs will be kept verbatim. By default, the API removes
      ANSI escape codes from the logs, keeping only printable characters.
      

  """
  @spec log(actor_task_id :: String.t(), opts :: keyword) ::
          {:ok, String.t()} | {:error, ApifyClient.Error.t()}
  def log(actor_task_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [
            download: "download",
            origin: "origin",
            raw: "raw",
            status: "status",
            stream: "stream"
          ],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id],
      call: {ApifyClient.API.ActorTasks.Runs.Last, :log},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/log",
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

  @doc """
  Metamorph last run of an Actor task

  Transforms the last run of the specified Actor task into a run of another Actor with
  a new input.

  This endpoint is a shortcut for [Metamorph Actor run](https://docs.apify.com/api/v2/actor-run-metamorph-post)
  on the Actor task's last run.

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.
    * `target_actor_id`: ID of a target Actor that the run should be transformed into.
    * `build`: Optional build of the target Actor.
      
      It can be either a build tag or build number. By default, the run uses
      the build specified in the default run configuration for the target
      Actor (typically `latest`).
      

  """
  @spec metamorph(actor_task_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.RunResponse.t()} | {:error, ApifyClient.Error.t()}
  def metamorph(actor_task_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [
            build: "build",
            origin: "origin",
            status: "status",
            target_actor_id: "targetActorId"
          ],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id],
      call: {ApifyClient.API.ActorTasks.Runs.Last, :metamorph},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/metamorph",
      method: :post,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.RunResponse, :t}},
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

  @doc """
  Reboot last run of an Actor task

  Reboots the last run of the specified Actor task and returns an object that
  contains all the details about the rebooted run.

  This endpoint is a shortcut for [Reboot Actor run](https://docs.apify.com/api/v2/actor-run-reboot-post)
  on the Actor task's last run. Only runs with status `RUNNING` can be rebooted. The run's
  container will be restarted, so any data not persisted in the key-value store, dataset,
  or request queue will be lost.

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.

  """
  @spec reboot(actor_task_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.RunResponse.t()} | {:error, ApifyClient.Error.t()}
  def reboot(actor_task_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [origin: "origin", status: "status"], Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id],
      call: {ApifyClient.API.ActorTasks.Runs.Last, :reboot},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/reboot",
      method: :post,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.RunResponse, :t}},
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

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(:get_200_json_resp) do
    [data: {ApifyClient.Schemas.Run, :t}]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(:get_200_json_resp) do
    [data: "data"]
  end
end
