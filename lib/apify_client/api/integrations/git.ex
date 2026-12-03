defmodule ApifyClient.API.Integrations.Git do
  @moduledoc """
  Provides API endpoints related to api/integrations/git
  """

  @default_client ApifyClient.Client

  @doc """
  Create git repository

  Creates a repository through a connected git account and commits the initial files into it, either the given
  `files` or the files of an Actor template archive (`templateArchiveUrl`).

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec create_repo(
          provider_id :: String.t(),
          body :: ApifyClient.Schemas.CreateGitRepoRequest.t(),
          opts :: keyword
        ) :: {:ok, ApifyClient.Schemas.GitRepoResponse.t()} | {:error, ApifyClient.Error.t()}
  def create_repo(provider_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [provider_id: provider_id, body: body],
      call: {ApifyClient.API.Integrations.Git, :create_repo},
      url:
        "/v2/integrations/git/#{URI.encode(to_string(provider_id), &URI.char_unreserved?/1)}/create-repo",
      body: body,
      method: :post,
      request: [{"application/json", {ApifyClient.Schemas.CreateGitRepoRequest, :t}}],
      response: [
        {201, {ApifyClient.Schemas.GitRepoResponse, :t}},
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
  Get git provider integrations

  Gets your connected git provider accounts (GitHub App, GitLab and Bitbucket), each with the workspaces you can
  create a repository in. Only authorized accounts are returned, and accounts whose access was revoked are left
  out.

  Use the `id` of an integration as the `providerId` in the
  [Create git repository](https://docs.apify.com/api/v2/integrations-git-create-repo-post) and
  [Register deployment key](https://docs.apify.com/api/v2/integrations-git-register-deployment-key-post) endpoints.

  """
  @spec list(opts :: keyword) ::
          {:ok, ApifyClient.Schemas.ListOfGitProviderIntegrationsResponse.t()}
          | {:error, ApifyClient.Error.t()}
  def list(opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [],
      call: {ApifyClient.API.Integrations.Git, :list},
      url: "/v2/integrations/git",
      method: :get,
      response: [
        {200, {ApifyClient.Schemas.ListOfGitProviderIntegrationsResponse, :t}},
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
  Register deployment key

  Registers the Actor's deployment key (a read-only SSH key generated for every Actor) on a repository through a
  connected git account, so that Apify can clone the repository when building the Actor.

  You need write access to the Actor. The repository's host must match the provider of the connected account.
  If the key is already registered on the repository, nothing changes. On GitHub, registering the key on another
  repository removes it from the previously linked one.

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec register_deployment_key(
          provider_id :: String.t(),
          body :: ApifyClient.Schemas.RegisterDeploymentKeyRequest.t(),
          opts :: keyword
        ) ::
          {:ok, ApifyClient.Schemas.RegisterDeploymentKeyResponse.t()}
          | {:error, ApifyClient.Error.t()}
  def register_deployment_key(provider_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [provider_id: provider_id, body: body],
      call: {ApifyClient.API.Integrations.Git, :register_deployment_key},
      url:
        "/v2/integrations/git/#{URI.encode(to_string(provider_id), &URI.char_unreserved?/1)}/register-deployment-key",
      body: body,
      method: :post,
      request: [{"application/json", {ApifyClient.Schemas.RegisterDeploymentKeyRequest, :t}}],
      response: [
        {201, {ApifyClient.Schemas.RegisterDeploymentKeyResponse, :t}},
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
