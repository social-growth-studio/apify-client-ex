defmodule ApifyClient.Schemas.EnvVarRequest do
  @moduledoc """
  Provides struct and type for a Schemas.EnvVarRequest
  """

  @type t :: %__MODULE__{is_secret: boolean | nil, name: String.t(), value: String.t()}

  defstruct [:is_secret, :name, :value]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [is_secret: {:union, [:boolean, :null]}, name: :string, value: :string]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [is_secret: "isSecret", name: "name", value: "value"]
  end
end
