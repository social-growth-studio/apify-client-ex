defmodule ApifyClient.Schemas.CreateGitRepoRequest do
  @moduledoc """
  Provides struct and type for a Schemas.CreateGitRepoRequest
  """

  @type t :: %__MODULE__{
          files: [ApifyClient.Schemas.GitRepoFile.t()] | nil,
          is_private: boolean,
          repo_name: String.t(),
          template_archive_url: String.t() | nil,
          workspace: String.t()
        }

  defstruct [:files, :is_private, :repo_name, :template_archive_url, :workspace]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      files: [{ApifyClient.Schemas.GitRepoFile, :t}],
      is_private: :boolean,
      repo_name: :string,
      template_archive_url: :string,
      workspace: :string
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      files: "files",
      is_private: "isPrivate",
      repo_name: "repoName",
      template_archive_url: "templateArchiveUrl",
      workspace: "workspace"
    ]
  end
end
