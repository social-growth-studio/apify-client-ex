defmodule ApifyClient.Schemas.SourceCodeFile do
  @moduledoc """
  Provides struct and type for a Schemas.SourceCodeFile
  """

  @type t :: %__MODULE__{content: String.t() | nil, format: String.t() | nil, name: String.t()}

  defstruct [:content, :format, :name]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [content: {:union, [:string, :null]}, format: {:enum, ["BASE64", "TEXT"]}, name: :string]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [content: "content", format: "format", name: "name"]
  end
end
