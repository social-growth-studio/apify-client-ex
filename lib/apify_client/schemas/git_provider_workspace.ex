defmodule ApifyClient.Schemas.GitProviderWorkspace do
  @moduledoc """
  Provides struct and type for a Schemas.GitProviderWorkspace
  """

  @type t :: %__MODULE__{id: String.t(), label: String.t()}

  defstruct [:id, :label]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [id: :string, label: :string]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [id: "id", label: "label"]
  end
end
