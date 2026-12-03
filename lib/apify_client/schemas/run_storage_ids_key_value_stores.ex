defmodule ApifyClient.Schemas.RunStorageIdsKeyValueStores do
  @moduledoc """
  Provides struct and type for a Schemas.RunStorageIdsKeyValueStores
  """

  @type t :: %__MODULE__{default: String.t() | nil}

  defstruct [:default]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [default: :string]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [default: "default"]
  end
end
