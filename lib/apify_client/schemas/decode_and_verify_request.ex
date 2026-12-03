defmodule ApifyClient.Schemas.DecodeAndVerifyRequest do
  @moduledoc """
  Provides struct and type for a Schemas.DecodeAndVerifyRequest
  """

  @type t :: %__MODULE__{encoded: String.t()}

  defstruct [:encoded]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [encoded: :string]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [encoded: "encoded"]
  end
end
