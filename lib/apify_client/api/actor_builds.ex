defmodule ApifyClient.API.ActorBuilds do
  @moduledoc """
  Provides API endpoints related to api/actor builds
  """

  @default_client ApifyClient.Client

  @type abort_200_json_resp :: %{data: ApifyClient.Schemas.Build.t() | nil}

  @doc """
  Abort Actor build

  Aborts an Actor build and returns an object that contains all the details
  about the build.

  Only builds that are starting or running are aborted. For builds with status
  `FINISHED`, `FAILED`, `ABORTING` and `TIMED-OUT` this call does nothing.

  """
  @spec abort(build_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.API.ActorBuilds.abort_200_json_resp()}
          | {:error, ApifyClient.Error.t()}
  def abort(build_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [build_id: build_id],
      call: {ApifyClient.API.ActorBuilds, :abort},
      url: "/v2/actor-builds/#{URI.encode(to_string(build_id), &URI.char_unreserved?/1)}/abort",
      method: :post,
      response: [
        {200, {ApifyClient.API.ActorBuilds, :abort_200_json_resp}},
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
  Delete Actor build

  Delete the build. The build that is the current default build for the Actor
  cannot be deleted.

  Only users with build permissions for the Actor can delete builds.

  """
  @spec delete(build_id :: String.t(), opts :: keyword) :: :ok | {:error, ApifyClient.Error.t()}
  def delete(build_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [build_id: build_id],
      call: {ApifyClient.API.ActorBuilds, :delete},
      url: "/v2/actor-builds/#{URI.encode(to_string(build_id), &URI.char_unreserved?/1)}",
      method: :delete,
      response: [
        {204, :null},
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

  @type get_200_json_resp :: %{data: ApifyClient.Schemas.Build.t() | nil}

  @doc """
  Get Actor build

  Gets an object that contains all the details about a specific build of an
  Actor.

  By passing the optional `waitForFinish` parameter the API endpoint will
  synchronously wait for the build to finish. This is useful to avoid periodic
  polling when waiting for an Actor build to finish.

  This endpoint does not require the authentication token. Instead, calls are authenticated using a hard-to-guess ID of the build. However,
  if you access the endpoint without the token, certain attributes, such as `usageUsd` and `usageTotalUsd`, will be hidden.

  ## Options

    * `wait_for_finish`: The maximum number of seconds the server waits for the build to finish.
      By default it is `0`, the maximum value is `60`. <!-- MAX_ACTOR_JOB_ASYNC_WAIT_SECS -->
      If the build finishes in time then the returned build object will have a
      terminal status (e.g. `SUCCEEDED`), otherwise it will have a transitional status (e.g. `RUNNING`).
      

  """
  @spec get(build_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.API.ActorBuilds.get_200_json_resp()} | {:error, ApifyClient.Error.t()}
  def get(build_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [wait_for_finish: "waitForFinish"], Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [build_id: build_id],
      call: {ApifyClient.API.ActorBuilds, :get},
      url: "/v2/actor-builds/#{URI.encode(to_string(build_id), &URI.char_unreserved?/1)}",
      method: :get,
      query: query,
      response: [
        {200, {ApifyClient.API.ActorBuilds, :get_200_json_resp}},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
        {401, {ApifyClient.Schemas.ErrorResponse, :t}},
        {403, {ApifyClient.Schemas.ErrorResponse, :t}},
        {404, {ApifyClient.Schemas.ErrorResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {408, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get list of user's Actor builds

  Gets a list of all builds for a user. The response is a JSON array of
  objects, where each object contains basic information about a single build.

  The endpoint supports pagination using the `limit` and `offset` parameters
  and it will not return more than 1000 records.

  By default, the records are sorted by the `startedAt` field in ascending
  order. Therefore, you can use pagination to incrementally fetch all builds while
  new ones are still being started. To sort the records in descending order, use
  the `desc=1` parameter.

  ## Options

    * `offset`: Number of items that should be skipped at the start. The default value is `0`.
      
    * `limit`: Maximum number of items to return. The default value as well as the maximum is `1000`.
      
    * `desc`: If `true` or `1` then the objects are sorted by the `startedAt` field in
      descending order. By default, they are sorted in ascending order.
      

  """
  @spec list(opts :: keyword) ::
          {:ok, ApifyClient.Schemas.ListOfBuildsResponse.t()} | {:error, ApifyClient.Error.t()}
  def list(opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [desc: "desc", limit: "limit", offset: "offset"],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [],
      call: {ApifyClient.API.ActorBuilds, :list},
      url: "/v2/actor-builds",
      method: :get,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.ListOfBuildsResponse, :t}},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
        {401, {ApifyClient.Schemas.ErrorResponse, :t}},
        {403, {ApifyClient.Schemas.ErrorResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get Actor build's log

  Retrieves Actor build's logs.

  This endpoint is a shortcut for getting the build's log. Same as [Get Actor build or run log](https://docs.apify.com/api/v2/log-get) endpoint.

  ## Options

    * `stream`: If `true` or `1` then the logs will be streamed as long as the run or build is running.
      
    * `download`: If `true` or `1` then the web browser will download the log file rather than open it in a tab.
      

  """
  @spec log(build_id :: String.t(), opts :: keyword) ::
          {:ok, String.t()} | {:error, ApifyClient.Error.t()}
  def log(build_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [download: "download", stream: "stream"], Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [build_id: build_id],
      call: {ApifyClient.API.ActorBuilds, :log},
      url: "/v2/actor-builds/#{URI.encode(to_string(build_id), &URI.char_unreserved?/1)}/log",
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
  Get OpenAPI definition of Actor build

  Get the OpenAPI definition for Actor builds. Two similar endpoints are available:

  - [Get OpenAPI definition of Actor build](https://docs.apify.com/api/v2/actor-openapi-json-get) (`/v2/actors/{actorId}/builds/{buildId}/openapi.json`): Requires both `actorId` and `buildId`. Use `default` as the `buildId` to get the OpenAPI schema for the default Actor build.
  - [Get OpenAPI definition of Actor build](https://docs.apify.com/api/v2/actor-build-openapi-json-get) (`/v2/actor-builds/{buildId}/openapi.json`): Requires only `buildId`.

  Get the OpenAPI definition for a specific Actor build.

  This endpoint doesn't require the authentication token if the Actor is public or if the build's owner has
  [general resource access](https://docs.apify.com/account/collaboration/general-resource-access) set to
  **Anyone with ID can read**. Otherwise, the token must have access to the build.

  :::note

  You can also use the [Get OpenAPI definition of Actor build](https://docs.apify.com/api/v2/actor-openapi-json-get) endpoint (`/v2/actors/{actorId}/builds/{buildId}/openapi.json`) to get the OpenAPI definition for a build.

  :::

  """
  @spec openapi_json(build_id :: String.t(), opts :: keyword) ::
          {:ok, map} | {:error, ApifyClient.Error.t()}
  def openapi_json(build_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [build_id: build_id],
      call: {ApifyClient.API.ActorBuilds, :openapi_json},
      url:
        "/v2/actor-builds/#{URI.encode(to_string(build_id), &URI.char_unreserved?/1)}/openapi.json",
      method: :get,
      response: [
        {200, :map},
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
  def __fields__(:abort_200_json_resp) do
    [data: {ApifyClient.Schemas.Build, :t}]
  end

  def __fields__(:get_200_json_resp) do
    [data: {ApifyClient.Schemas.Build, :t}]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(:abort_200_json_resp) do
    [data: "data"]
  end

  def __json_names__(:get_200_json_resp) do
    [data: "data"]
  end
end
