defmodule ApifyClient.Schemas.DatasetStatistics do
  @moduledoc """
  Provides struct and type for a Schemas.DatasetStatistics
  """

  @type t :: %__MODULE__{field_statistics: map | nil}

  defstruct [:field_statistics]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [field_statistics: {:union, [:map, :null]}]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [field_statistics: "fieldStatistics"]
  end
end
