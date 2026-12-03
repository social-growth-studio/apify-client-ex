defmodule ApifyClient.API.Actors.Runs do
  @moduledoc """
  Provides API endpoints related to api/actors/runs
  """

  @default_client ApifyClient.Client

  @doc """
  Run Actor

  Runs an Actor and immediately returns without waiting for the run to finish.

  The POST payload including its `Content-Type` header is passed as `INPUT` to
  the Actor (usually `application/json`).

  The Actor is started with the default options; you can override them using
  various URL query parameters.

  The response is the Run object as returned by the [Get Actor run](https://docs.apify.com/api/v2/actor-run-get) API
  endpoint.

  If you want to wait for the run to finish and receive the actual output of
  the Actor as the response, please use the [Run Actor synchronously and get key-value store record](https://docs.apify.com/api/v2/actor-run-sync-post)
  or [Run Actor synchronously and get dataset items](https://docs.apify.com/api/v2/actor-run-sync-get-dataset-items-post)
  endpoint instead.

  To fetch the Actor run results that are typically stored in the default
  dataset, you'll need to pass the ID received in the `defaultDatasetId` field
  received in the response JSON to the [Get dataset items](https://docs.apify.com/api/v2/dataset-items-get)
  API endpoint.

  ## Options

    * `timeout`: Optional timeout for the run, in seconds. By default, the run uses the timeout from its configuration.
      
    * `memory`: Memory limit for the run, in megabytes. You can set the amount of memory to a power of 2 with a minimum of 128.
      By default, the run uses the memory limit from its configuration. Don't change this value unless the Actor's
      documentation recommends it or you're aware of the consequences.
      
    * `max_items`: Specifies the maximum number of dataset items that will be charged for pay-per-result Actors.
      This does NOT guarantee that the Actor will return only this many items.
      It only ensures you won't be charged for more than this number of items.
      Only works for pay-per-result Actors.
      Value can be accessed in the actor run using `ACTOR_MAX_PAID_DATASET_ITEMS` environment variable.
      
    * `max_total_charge_usd`: Specifies the maximum total cost of the run.
      Use it to cap the total amount charged for all pricing models.
      You can access the maximum cost in your Actor
      by using the `ACTOR_MAX_TOTAL_CHARGE_USD` environment variable.
      
    * `restart_on_error`: Determines whether the run will be restarted if it fails.
      
    * `build`: Specifies the Actor build to run. It can be either a build tag or build number.
      By default, the run uses the build from its configuration (typically `latest`).
      
    * `wait_for_finish`: The maximum number of seconds the server waits for the run to finish. By
      default it is `0`, the maximum value is `60`. <!-- MAX_ACTOR_JOB_ASYNC_WAIT_SECS -->
      If the run finishes in time then the returned run object will have a terminal status (e.g. `SUCCEEDED`),
      otherwise it will have a transitional status (e.g. `RUNNING`).
      
    * `webhooks`: Specifies optional webhooks associated with the Actor run, which can be used to receive a notification
      e.g. when the Actor finished or failed. The value is a Base64-encoded JSON array whose items follow
      the WebhookRepresentation schema. For more information, see
      [Webhooks documentation](https://docs.apify.com/platform/integrations/webhooks).
      
    * `force_permission_level`: Overrides the Actor's permission level for this specific run. Use to test restricted permissions
      before deploying changes to your Actor or to temporarily elevate or restrict access. If you don't specify this
      parameter, the Actor uses its configured default permission level. For more information on permissions, see the
      [documentation](https://docs.apify.com/platform/actors/development/permissions).
      

  ## Request Body

  **Content Types**: `*/*`, `application/json`

  """
  @spec create(actor_id :: String.t(), body :: map, opts :: keyword) ::
          {:ok, ApifyClient.Schemas.RunResponse.t()} | {:error, ApifyClient.Error.t()}
  def create(actor_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [
            build: "build",
            force_permission_level: "forcePermissionLevel",
            max_items: "maxItems",
            max_total_charge_usd: "maxTotalChargeUsd",
            memory: "memory",
            restart_on_error: "restartOnError",
            timeout: "timeout",
            wait_for_finish: "waitForFinish",
            webhooks: "webhooks"
          ],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_id: actor_id, body: body],
      call: {ApifyClient.API.Actors.Runs, :create},
      url: "/v2/actors/#{URI.encode(to_string(actor_id), &URI.char_unreserved?/1)}/runs",
      body: body,
      method: :post,
      query: query,
      request: [{"*/*", :map}, {"application/json", :map}],
      response: [
        {201, {ApifyClient.Schemas.RunResponse, :t}},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
        {401, {ApifyClient.Schemas.ErrorResponse, :t}},
        {402, {ApifyClient.Schemas.ErrorResponse, :t}},
        {403, {ApifyClient.Schemas.ErrorResponse, :t}},
        {404, {ApifyClient.Schemas.ErrorResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {408, {ApifyClient.Schemas.ErrorResponse, :t}},
        {413, {ApifyClient.Schemas.ErrorResponse, :t}},
        {415, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get list of Actor's runs

  Gets the list of runs of a specific Actor. The response is a list of
  objects, where each object contains basic information about a single Actor run.

  The endpoint supports pagination using the `limit` and `offset` parameters
  and it will not return more than 1000 array elements.

  By default, the records are sorted by the `startedAt` field in ascending
  order, therefore you can use pagination to incrementally fetch all records while
  new ones are still being created. To sort the records in descending order, use
  `desc=1` parameter. You can also filter runs by status ([available
  statuses](https://docs.apify.com/platform/actors/running/runs-and-builds#lifecycle)).

  ## Options

    * `offset`: Number of items that should be skipped at the start. The default value is `0`.
      
    * `limit`: Maximum number of items to return. The default value as well as the maximum is `1000`.
      
    * `desc`: If `true` or `1` then the objects are sorted by the `startedAt` field in
      descending order. By default, they are sorted in ascending order.
      
    * `status`: Single status or comma-separated list of statuses, see ([available
      statuses](https://docs.apify.com/platform/actors/running/runs-and-builds#lifecycle)). Used to filter runs by the specified statuses only.
      
    * `started_after`: Filter runs that started after the specified date and time (inclusive).
      The value must be a valid ISO 8601 datetime string (UTC).
      
    * `started_before`: Filter runs that started before the specified date and time (inclusive).
      The value must be a valid ISO 8601 datetime string (UTC).
      
    * `deployment`: Single Actor Standby deployment or comma-separated list of deployments (`SINGLE_TENANT`, `MULTI_TENANT_FREE_USERS`,
      `MULTI_TENANT_PAYING_USERS` or `MULTI_TENANT_OWNER_PAID`). Used to filter Actor Standby runs by the pool that
      serves them. Requires the `status` parameter with only non-terminal statuses (`READY`, `RUNNING`, `TIMING-OUT` or
      `ABORTING`).
      

  """
  @spec list(actor_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.ListOfRunsResponse.t()} | {:error, ApifyClient.Error.t()}
  def list(actor_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [
            deployment: "deployment",
            desc: "desc",
            limit: "limit",
            offset: "offset",
            started_after: "startedAfter",
            started_before: "startedBefore",
            status: "status"
          ],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_id: actor_id],
      call: {ApifyClient.API.Actors.Runs, :list},
      url: "/v2/actors/#{URI.encode(to_string(actor_id), &URI.char_unreserved?/1)}/runs",
      method: :get,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.ListOfRunsResponse, :t}},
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

  @type resurrect_200_json_resp :: %{data: ApifyClient.Schemas.Run.t() | nil}

  @doc """
  Resurrect Actor run

  **[DEPRECATED]** API endpoints related to run of the Actor were moved under
  new namespace `actor-runs`
  ([Manage Actor runs](https://docs.apify.com/api/v2/actor-runs)). Resurrects a finished
  Actor run and returns an object that contains all the details about the
  resurrected run.

  Only finished runs, i.e. runs with status `SUCCEEDED`, `FAILED`, `ABORTED`
  and `TIMED-OUT` can be resurrected.
  Run status will be updated to RUNNING and its container will be restarted
  with the same storages
  (the same behaviour as when the run gets migrated to the new server).

  For more information, see the [Actor
  docs](https://docs.apify.com/platform/actors/running/runs-and-builds#resurrect-a-finished-run).

  ## Options

    * `build`: Specifies the Actor build to run. It can be either a build tag or build number.
      By default, the run is resurrected with the same build it originally used. Specifically,
      if a run was first started with the `latest` tag, which resolves to version `0.0.3` at the
      time, a run resurrected without this parameter will continue running with `0.0.3`, even if
      `latest` already points to a newer build.
      
    * `timeout`: Optional timeout for the run, in seconds. By default, the run uses the timeout
      specified in the run that is being resurrected.
      
    * `memory`: Memory limit for the run, in megabytes. The amount of memory can be set to a power of 2
      with a minimum of 128. By default, the run uses the memory limit specified in the run
      that is being resurrected.
      
    * `restart_on_error`: Determines whether the resurrected run will be restarted if it fails.
      By default, the resurrected run uses the same setting as before.
      

  """
  @spec resurrect(actor_id :: String.t(), run_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.API.Actors.Runs.resurrect_200_json_resp()}
          | {:error, ApifyClient.Error.t()}
  def resurrect(actor_id, run_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [
            build: "build",
            memory: "memory",
            restart_on_error: "restartOnError",
            timeout: "timeout"
          ],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_id: actor_id, run_id: run_id],
      call: {ApifyClient.API.Actors.Runs, :resurrect},
      url:
        "/v2/actors/#{URI.encode(to_string(actor_id), &URI.char_unreserved?/1)}/runs/#{URI.encode(to_string(run_id), &URI.char_unreserved?/1)}/resurrect",
      method: :post,
      query: query,
      response: [
        {200, {ApifyClient.API.Actors.Runs, :resurrect_200_json_resp}},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
        {401, {ApifyClient.Schemas.ErrorResponse, :t}},
        {402, {ApifyClient.Schemas.ErrorResponse, :t}},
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
  def __fields__(:resurrect_200_json_resp) do
    [data: {ApifyClient.Schemas.Run, :t}]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(:resurrect_200_json_resp) do
    [data: "data"]
  end
end
