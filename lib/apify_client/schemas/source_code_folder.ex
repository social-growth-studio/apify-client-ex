defmodule ApifyClient.Schemas.SourceCodeFolder do
  @moduledoc """
  Provides struct and type for a Schemas.SourceCodeFolder
  """

  @type t :: %__MODULE__{folder: boolean, name: String.t()}

  defstruct [:folder, :name]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [folder: :boolean, name: :string]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [folder: "folder", name: "name"]
  end
end
