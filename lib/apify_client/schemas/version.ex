defmodule ApifyClient.Schemas.Version do
  @moduledoc """
  Provides struct and type for a Schemas.Version
  """

  @type t :: %__MODULE__{
          actor_path: String.t() | nil,
          apply_env_vars_to_build: boolean | nil,
          bitbucket_webhook_id: String.t() | nil,
          build_tag: String.t() | nil,
          env_vars: [ApifyClient.Schemas.EnvVar.t()] | nil,
          git_hub_gist_url: String.t() | nil,
          git_repo_url: String.t() | nil,
          github_webhook_id: integer | nil,
          gitlab_webhook_id: integer | nil,
          source_files:
            [ApifyClient.Schemas.SourceCodeFile.t() | ApifyClient.Schemas.SourceCodeFolder.t()]
            | nil,
          source_type: String.t() | nil,
          tarball_url: String.t() | nil,
          version_number: String.t()
        }

  defstruct [
    :actor_path,
    :apply_env_vars_to_build,
    :bitbucket_webhook_id,
    :build_tag,
    :env_vars,
    :git_hub_gist_url,
    :git_repo_url,
    :github_webhook_id,
    :gitlab_webhook_id,
    :source_files,
    :source_type,
    :tarball_url,
    :version_number
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      actor_path: {:union, [:string, :null]},
      apply_env_vars_to_build: {:union, [:boolean, :null]},
      bitbucket_webhook_id: {:union, [:string, :null]},
      build_tag: {:union, [:string, :null]},
      env_vars: {:union, [[{ApifyClient.Schemas.EnvVar, :t}], :null]},
      git_hub_gist_url: {:union, [:string, :null]},
      git_repo_url: {:union, [:string, :null]},
      github_webhook_id: {:union, [:integer, :null]},
      gitlab_webhook_id: {:union, [:integer, :null]},
      source_files: [
        union: [
          {ApifyClient.Schemas.SourceCodeFile, :t},
          {ApifyClient.Schemas.SourceCodeFolder, :t}
        ]
      ],
      source_type:
        {:union,
         [{:enum, ["SOURCE_FILES", "GIT_REPO", "TARBALL", "GITHUB_GIST", "SOURCE_CODE"]}, :null]},
      tarball_url: {:union, [:string, :null]},
      version_number: :string
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      actor_path: "actorPath",
      apply_env_vars_to_build: "applyEnvVarsToBuild",
      bitbucket_webhook_id: "bitbucketWebhookId",
      build_tag: "buildTag",
      env_vars: "envVars",
      git_hub_gist_url: "gitHubGistUrl",
      git_repo_url: "gitRepoUrl",
      github_webhook_id: "githubWebhookId",
      gitlab_webhook_id: "gitlabWebhookId",
      source_files: "sourceFiles",
      source_type: "sourceType",
      tarball_url: "tarballUrl",
      version_number: "versionNumber"
    ]
  end
end
