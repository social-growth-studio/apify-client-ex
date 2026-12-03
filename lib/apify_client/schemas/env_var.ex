defmodule ApifyClient.Schemas.EnvVar do
  @moduledoc """
  Provides struct and type for a Schemas.EnvVar
  """

  @type t :: %__MODULE__{
          is_secret: boolean | nil,
          name: String.t(),
          value: String.t() | nil,
          value_hash: String.t() | nil
        }

  defstruct [:is_secret, :name, :value, :value_hash]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [is_secret: {:union, [:boolean, :null]}, name: :string, value: :string, value_hash: :string]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [is_secret: "isSecret", name: "name", value: "value", value_hash: "valueHash"]
  end
end
