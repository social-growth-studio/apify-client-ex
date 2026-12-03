defmodule ApifyClient.Schemas.ListOfEnvVars do
  @moduledoc """
  Provides struct and type for a Schemas.ListOfEnvVars
  """

  @type t :: %__MODULE__{items: [ApifyClient.Schemas.EnvVar.t()], total: integer}

  defstruct [:items, :total]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [items: [{ApifyClient.Schemas.EnvVar, :t}], total: :integer]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [items: "items", total: "total"]
  end
end
