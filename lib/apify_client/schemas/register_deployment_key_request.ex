defmodule ApifyClient.Schemas.RegisterDeploymentKeyRequest do
  @moduledoc """
  Provides struct and type for a Schemas.RegisterDeploymentKeyRequest
  """

  @type t :: %__MODULE__{actor_id: String.t(), repo_name: String.t()}

  defstruct [:actor_id, :repo_name]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [actor_id: :string, repo_name: :string]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [actor_id: "actorId", repo_name: "repoName"]
  end
end
