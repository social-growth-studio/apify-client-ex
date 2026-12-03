defmodule ApifyClient.Schemas.GitRepoFile do
  @moduledoc """
  Provides struct and type for a Schemas.GitRepoFile
  """

  @type t :: %__MODULE__{content: String.t(), encoding: String.t(), path: String.t()}

  defstruct [:content, :encoding, :path]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [content: :string, encoding: {:enum, ["utf-8", "base64"]}, path: :string]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [content: "content", encoding: "encoding", path: "path"]
  end
end
