defmodule ApifyClient.API.Actors.Versions do
  @moduledoc """
  Provides API endpoints related to api/actors/versions
  """

  @default_client ApifyClient.Client

  @doc """
  Update Actor version build on push

  Turns automatic builds on push on or off for an Actor version whose source is a git repository.

  Enabling registers a push webhook on the repository through the connected git account given by `providerId`, so
  that every push to the repository builds the version. Disabling turns the webhook off on GitHub, or removes it
  on GitLab and Bitbucket.

  You need write access to the Actor. The version must have its source type set to a git repository, and the
  connected account must have permission to manage the repository's webhooks.

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec build_on_push(
          actor_id :: String.t(),
          version_number :: String.t(),
          body :: ApifyClient.Schemas.UpdateBuildOnPushRequest.t(),
          opts :: keyword
        ) :: :ok | {:error, ApifyClient.Error.t()}
  def build_on_push(actor_id, version_number, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [actor_id: actor_id, version_number: version_number, body: body],
      call: {ApifyClient.API.Actors.Versions, :build_on_push},
      url:
        "/v2/actors/#{URI.encode(to_string(actor_id), &URI.char_unreserved?/1)}/versions/#{URI.encode(to_string(version_number), &URI.char_unreserved?/1)}/build-on-push",
      body: body,
      method: :put,
      request: [{"application/json", {ApifyClient.Schemas.UpdateBuildOnPushRequest, :t}}],
      response: [
        {204, :null},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
        {401, {ApifyClient.Schemas.ErrorResponse, :t}},
        {403, {ApifyClient.Schemas.ErrorResponse, :t}},
        {404, {ApifyClient.Schemas.ErrorResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {413, {ApifyClient.Schemas.ErrorResponse, :t}},
        {415, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Create Actor version

  Creates a version of an Actor using values specified in a `Version`
  object passed as JSON in the POST
  payload.

  The request must specify `versionNumber` and `sourceType` parameters (as
  strings) in the JSON payload and a `Content-Type: application/json` HTTP
  header.

  Each `sourceType` requires its own additional properties to be passed to the
  JSON payload object. These are outlined in the `Version`
  object table below and in more detail in
  the [Apify
  documentation](https://docs.apify.com/platform/actors/development/deployment/source-types).

  For example, if an Actor's source code is stored in a [GitHub
  repository](https://docs.apify.com/platform/actors/development/deployment/source-types#git-repository),
  you will set the `sourceType` to `GIT_REPO` and pass the repository's URL in
  the `gitRepoUrl` property.

  ```
  {
      "versionNumber": "0.1",
      "sourceType": "GIT_REPO",
      "gitRepoUrl": "https://github.com/my-github-account/actor-repo"
  }
  ```

  If the Actor is in a subdirectory of the uploaded `SOURCE_FILES` or
  `TARBALL` source, such as in a monorepo, set `actorPath` to that
  directory, for example `"actorPath": "actors/typescript-actor"`.

  The response is the `Version` object as
  returned by the [Get Actor version](https://docs.apify.com/api/v2/actor-version-get) endpoint.

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec create(
          actor_id :: String.t(),
          body :: ApifyClient.Schemas.CreateVersionRequest.t(),
          opts :: keyword
        ) :: {:ok, ApifyClient.Schemas.VersionResponse.t()} | {:error, ApifyClient.Error.t()}
  def create(actor_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [actor_id: actor_id, body: body],
      call: {ApifyClient.API.Actors.Versions, :create},
      url: "/v2/actors/#{URI.encode(to_string(actor_id), &URI.char_unreserved?/1)}/versions",
      body: body,
      method: :post,
      request: [{"application/json", {ApifyClient.Schemas.CreateVersionRequest, :t}}],
      response: [
        {201, {ApifyClient.Schemas.VersionResponse, :t}},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
        {401, {ApifyClient.Schemas.ErrorResponse, :t}},
        {403, {ApifyClient.Schemas.ErrorResponse, :t}},
        {404, {ApifyClient.Schemas.ErrorResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {413, {ApifyClient.Schemas.ErrorResponse, :t}},
        {415, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Delete Actor version

  Deletes a specific version of Actor's source code.

  """
  @spec delete(actor_id :: String.t(), version_number :: String.t(), opts :: keyword) ::
          {:ok, map} | {:error, ApifyClient.Error.t()}
  def delete(actor_id, version_number, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [actor_id: actor_id, version_number: version_number],
      call: {ApifyClient.API.Actors.Versions, :delete},
      url:
        "/v2/actors/#{URI.encode(to_string(actor_id), &URI.char_unreserved?/1)}/versions/#{URI.encode(to_string(version_number), &URI.char_unreserved?/1)}",
      method: :delete,
      response: [
        {204, :map},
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
  Get Actor version

  Gets a `Version` object that contains all the details about a specific version of an Actor.

  """
  @spec get(actor_id :: String.t(), version_number :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.VersionResponse.t()} | {:error, ApifyClient.Error.t()}
  def get(actor_id, version_number, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [actor_id: actor_id, version_number: version_number],
      call: {ApifyClient.API.Actors.Versions, :get},
      url:
        "/v2/actors/#{URI.encode(to_string(actor_id), &URI.char_unreserved?/1)}/versions/#{URI.encode(to_string(version_number), &URI.char_unreserved?/1)}",
      method: :get,
      response: [
        {200, {ApifyClient.Schemas.VersionResponse, :t}},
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
  Get list of Actor versions

  Gets the list of versions of a specific Actor. The response is a JSON object
  with the list of `Version` objects, where each
  contains basic information about a single version.

  """
  @spec list(actor_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.ListOfVersionsResponse.t()} | {:error, ApifyClient.Error.t()}
  def list(actor_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [actor_id: actor_id],
      call: {ApifyClient.API.Actors.Versions, :list},
      url: "/v2/actors/#{URI.encode(to_string(actor_id), &URI.char_unreserved?/1)}/versions",
      method: :get,
      response: [
        {200, {ApifyClient.Schemas.ListOfVersionsResponse, :t}},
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
  Update Actor version

  Updates Actor version using values specified by a `Version` object passed as JSON in the POST payload.

  If the object does not define a specific property, its value will not be
  updated.

  An update that sends `sourceType`, `sourceFiles`, or `tarballUrl` without
  `actorPath` removes the version's stored `actorPath`. For a monorepo
  version, send `actorPath` again with every upload.

  The request needs to specify the `Content-Type: application/json` HTTP
  header!

  When providing your API authentication token, we recommend using the
  request's `Authorization` header, rather than the URL.
  For details, see [Authentication](https://docs.apify.com/api/v2#authentication).

  The response is the `Version` object as
  returned by the [Get Actor version](https://docs.apify.com/api/v2/actor-version-get) endpoint.

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec update(
          actor_id :: String.t(),
          version_number :: String.t(),
          body :: ApifyClient.Schemas.UpdateVersionRequest.t(),
          opts :: keyword
        ) :: {:ok, ApifyClient.Schemas.VersionResponse.t()} | {:error, ApifyClient.Error.t()}
  def update(actor_id, version_number, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [actor_id: actor_id, version_number: version_number, body: body],
      call: {ApifyClient.API.Actors.Versions, :update},
      url:
        "/v2/actors/#{URI.encode(to_string(actor_id), &URI.char_unreserved?/1)}/versions/#{URI.encode(to_string(version_number), &URI.char_unreserved?/1)}",
      body: body,
      method: :put,
      request: [{"application/json", {ApifyClient.Schemas.UpdateVersionRequest, :t}}],
      response: [
        {200, {ApifyClient.Schemas.VersionResponse, :t}},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
        {401, {ApifyClient.Schemas.ErrorResponse, :t}},
        {403, {ApifyClient.Schemas.ErrorResponse, :t}},
        {404, {ApifyClient.Schemas.ErrorResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {413, {ApifyClient.Schemas.ErrorResponse, :t}},
        {415, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end
end
