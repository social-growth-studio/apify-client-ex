defmodule ApifyClient.Schemas.PayPerEventActorPricingInfoPricingPerEvent do
  @moduledoc """
  Provides struct and type for a Schemas.PayPerEventActorPricingInfoPricingPerEvent
  """

  @type t :: %__MODULE__{actor_charge_events: map | nil}

  defstruct [:actor_charge_events]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [actor_charge_events: :map]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [actor_charge_events: "actorChargeEvents"]
  end
end
