defmodule ApifyClient.Schemas.GitProviderIntegration do
  @moduledoc """
  Provides struct and type for a Schemas.GitProviderIntegration
  """

  @type t :: %__MODULE__{
          add_workspace_url: String.t() | nil,
          id: String.t(),
          provider: String.t(),
          workspaces: [ApifyClient.Schemas.GitProviderWorkspace.t()]
        }

  defstruct [:add_workspace_url, :id, :provider, :workspaces]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      add_workspace_url: :string,
      id: :string,
      provider: {:enum, ["github", "gitlab", "bitbucket"]},
      workspaces: [{ApifyClient.Schemas.GitProviderWorkspace, :t}]
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      add_workspace_url: "addWorkspaceUrl",
      id: "id",
      provider: "provider",
      workspaces: "workspaces"
    ]
  end
end
