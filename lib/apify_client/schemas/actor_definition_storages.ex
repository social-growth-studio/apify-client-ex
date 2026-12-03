defmodule ApifyClient.Schemas.ActorDefinitionStorages do
  @moduledoc """
  Provides struct and type for a Schemas.ActorDefinitionStorages
  """

  @type t :: %__MODULE__{dataset: map | nil, datasets: map | nil, key_value_store: map | nil}

  defstruct [:dataset, :datasets, :key_value_store]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [dataset: :map, datasets: :map, key_value_store: :map]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [dataset: "dataset", datasets: "datasets", key_value_store: "keyValueStore"]
  end
end
