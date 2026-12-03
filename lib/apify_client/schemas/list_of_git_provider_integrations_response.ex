defmodule ApifyClient.Schemas.ListOfGitProviderIntegrationsResponse do
  @moduledoc """
  Provides struct and type for a Schemas.ListOfGitProviderIntegrationsResponse
  """

  @type t :: %__MODULE__{data: [ApifyClient.Schemas.GitProviderIntegration.t()]}

  defstruct [:data]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [data: [{ApifyClient.Schemas.GitProviderIntegration, :t}]]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [data: "data"]
  end
end
