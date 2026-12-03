defmodule ApifyClient.Schemas.GitRepo do
  @moduledoc """
  Provides struct and type for a Schemas.GitRepo
  """

  @type t :: %__MODULE__{html_url: String.t(), https_url: String.t(), ssh_url: String.t()}

  defstruct [:html_url, :https_url, :ssh_url]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [html_url: :string, https_url: :string, ssh_url: :string]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [html_url: "htmlUrl", https_url: "httpsUrl", ssh_url: "sshUrl"]
  end
end
