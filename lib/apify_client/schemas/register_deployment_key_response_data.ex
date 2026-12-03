defmodule ApifyClient.Schemas.RegisterDeploymentKeyResponseData do
  @moduledoc """
  Provides struct and type for a Schemas.RegisterDeploymentKeyResponseData
  """

  @type t :: %__MODULE__{repo_name: String.t()}

  defstruct [:repo_name]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [repo_name: :string]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [repo_name: "repoName"]
  end
end
