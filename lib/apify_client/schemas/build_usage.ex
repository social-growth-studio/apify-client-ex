defmodule ApifyClient.Schemas.BuildUsage do
  @moduledoc """
  Provides struct and type for a Schemas.BuildUsage
  """

  @type t :: %__MODULE__{actor_compute_units: number | nil}

  defstruct [:actor_compute_units]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [actor_compute_units: {:union, [:number, :null]}]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [actor_compute_units: "ACTOR_COMPUTE_UNITS"]
  end
end
