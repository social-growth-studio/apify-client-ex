defmodule ApifyClient.API.Actors.Versions.EnvVars do
  @moduledoc """
  Provides API endpoints related to api/actors/versions/env vars
  """

  @default_client ApifyClient.Client

  @doc """
  Create environment variable in Actor version

  Creates an environment variable of an Actor using values specified in an
  `EnvVar` object passed as
  JSON in the POST payload.

  The request must specify `name` and `value` parameters (as strings) in the
  JSON payload and a `Content-Type: application/json` HTTP header.

  ```
  {
      "name": "ENV_VAR_NAME",
      "value": "my-env-var"
  }
  ```

  The response is the `EnvVar`
  object as returned by the [Get environment variable of Actor version](https://docs.apify.com/api/v2/actor-version-env-var-get)
  endpoint.

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec create(
          actor_id :: String.t(),
          version_number :: String.t(),
          body :: ApifyClient.Schemas.EnvVarRequest.t(),
          opts :: keyword
        ) :: {:ok, ApifyClient.Schemas.EnvVarResponse.t()} | {:error, ApifyClient.Error.t()}
  def create(actor_id, version_number, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [actor_id: actor_id, version_number: version_number, body: body],
      call: {ApifyClient.API.Actors.Versions.EnvVars, :create},
      url:
        "/v2/actors/#{URI.encode(to_string(actor_id), &URI.char_unreserved?/1)}/versions/#{URI.encode(to_string(version_number), &URI.char_unreserved?/1)}/env-vars",
      body: body,
      method: :post,
      request: [{"application/json", {ApifyClient.Schemas.EnvVarRequest, :t}}],
      response: [
        {201, {ApifyClient.Schemas.EnvVarResponse, :t}},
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
  Delete environment variable from Actor version

  Deletes a specific environment variable.
  """
  @spec delete(
          actor_id :: String.t(),
          version_number :: String.t(),
          env_var_name :: String.t(),
          opts :: keyword
        ) :: {:ok, map} | {:error, ApifyClient.Error.t()}
  def delete(actor_id, version_number, env_var_name, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [actor_id: actor_id, version_number: version_number, env_var_name: env_var_name],
      call: {ApifyClient.API.Actors.Versions.EnvVars, :delete},
      url:
        "/v2/actors/#{URI.encode(to_string(actor_id), &URI.char_unreserved?/1)}/versions/#{URI.encode(to_string(version_number), &URI.char_unreserved?/1)}/env-vars/#{URI.encode(to_string(env_var_name), &URI.char_unreserved?/1)}",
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
  Get environment variable of Actor version

  Gets an `EnvVar` object that
  contains all the details about a specific environment variable of an Actor.

  If `isSecret` is set to `true`, then `value` will never be returned.

  """
  @spec get(
          actor_id :: String.t(),
          version_number :: String.t(),
          env_var_name :: String.t(),
          opts :: keyword
        ) :: {:ok, ApifyClient.Schemas.EnvVarResponse.t()} | {:error, ApifyClient.Error.t()}
  def get(actor_id, version_number, env_var_name, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [actor_id: actor_id, version_number: version_number, env_var_name: env_var_name],
      call: {ApifyClient.API.Actors.Versions.EnvVars, :get},
      url:
        "/v2/actors/#{URI.encode(to_string(actor_id), &URI.char_unreserved?/1)}/versions/#{URI.encode(to_string(version_number), &URI.char_unreserved?/1)}/env-vars/#{URI.encode(to_string(env_var_name), &URI.char_unreserved?/1)}",
      method: :get,
      response: [
        {200, {ApifyClient.Schemas.EnvVarResponse, :t}},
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
  Get list of environment variables of Actor version

  Gets the list of environment variables for a specific version of an Actor.
  The response is a JSON object with the list of `EnvVar` objects, where each contains basic information about a single environment variable.

  """
  @spec list(actor_id :: String.t(), version_number :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.ListOfEnvVarsResponse.t()} | {:error, ApifyClient.Error.t()}
  def list(actor_id, version_number, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [actor_id: actor_id, version_number: version_number],
      call: {ApifyClient.API.Actors.Versions.EnvVars, :list},
      url:
        "/v2/actors/#{URI.encode(to_string(actor_id), &URI.char_unreserved?/1)}/versions/#{URI.encode(to_string(version_number), &URI.char_unreserved?/1)}/env-vars",
      method: :get,
      response: [
        {200, {ApifyClient.Schemas.ListOfEnvVarsResponse, :t}},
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
  Update environment variable in Actor version

  Updates Actor environment variable using values specified by an `EnvVar`
  object
  passed as JSON in the POST payload.
  If the object does not define a specific property, its value will not be
  updated.

  The request needs to specify the `Content-Type: application/json` HTTP
  header!

  When providing your API authentication token, we recommend using the
  request's `Authorization` header, rather than the URL.
  For details, see [Authentication](https://docs.apify.com/api/v2#authentication).

  The response is the `EnvVar` object as returned by the
  [Get environment variable of Actor version](https://docs.apify.com/api/v2/actor-version-env-var-get)
  endpoint.

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec update(
          actor_id :: String.t(),
          version_number :: String.t(),
          env_var_name :: String.t(),
          body :: ApifyClient.Schemas.EnvVarRequest.t(),
          opts :: keyword
        ) :: {:ok, ApifyClient.Schemas.EnvVarResponse.t()} | {:error, ApifyClient.Error.t()}
  def update(actor_id, version_number, env_var_name, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [
        actor_id: actor_id,
        version_number: version_number,
        env_var_name: env_var_name,
        body: body
      ],
      call: {ApifyClient.API.Actors.Versions.EnvVars, :update},
      url:
        "/v2/actors/#{URI.encode(to_string(actor_id), &URI.char_unreserved?/1)}/versions/#{URI.encode(to_string(version_number), &URI.char_unreserved?/1)}/env-vars/#{URI.encode(to_string(env_var_name), &URI.char_unreserved?/1)}",
      body: body,
      method: :put,
      request: [{"application/json", {ApifyClient.Schemas.EnvVarRequest, :t}}],
      response: [
        {200, {ApifyClient.Schemas.EnvVarResponse, :t}},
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
