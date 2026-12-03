defmodule ApifyClient.Schemas.BuildActVersion do
  @moduledoc """
  Provides struct and type for a Schemas.BuildActVersion
  """

  @type t :: %__MODULE__{
          actor_path: String.t() | nil,
          build_tag: String.t() | nil,
          git_hub_gist_url: String.t() | nil,
          git_repo_url: String.t() | nil,
          source_files: [ApifyClient.Schemas.SourceCodeFile.t()] | nil,
          source_type: String.t() | nil,
          tarball_url: String.t() | nil,
          version_number: String.t() | nil
        }

  defstruct [
    :actor_path,
    :build_tag,
    :git_hub_gist_url,
    :git_repo_url,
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
      build_tag: {:union, [:string, :null]},
      git_hub_gist_url: :string,
      git_repo_url: :string,
      source_files: [{ApifyClient.Schemas.SourceCodeFile, :t}],
      source_type: {:enum, ["SOURCE_FILES", "GIT_REPO", "TARBALL", "GITHUB_GIST", "SOURCE_CODE"]},
      tarball_url: :string,
      version_number: :string
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      actor_path: "actorPath",
      build_tag: "buildTag",
      git_hub_gist_url: "gitHubGistUrl",
      git_repo_url: "gitRepoUrl",
      source_files: "sourceFiles",
      source_type: "sourceType",
      tarball_url: "tarballUrl",
      version_number: "versionNumber"
    ]
  end
end
