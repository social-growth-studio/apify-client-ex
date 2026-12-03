defmodule ApifyClient.Schemas.UserProxyInfo do
  @moduledoc """
  Provides struct and type for a Schemas.UserProxyInfo
  """

  @type t :: %__MODULE__{
          effective_platform_features: ApifyClient.Schemas.EffectivePlatformFeatures.t(),
          is_paying: boolean,
          plan: ApifyClient.Schemas.UserProxyPlan.t()
        }

  defstruct [:effective_platform_features, :is_paying, :plan]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      effective_platform_features: {ApifyClient.Schemas.EffectivePlatformFeatures, :t},
      is_paying: :boolean,
      plan: {ApifyClient.Schemas.UserProxyPlan, :t}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      effective_platform_features: "effectivePlatformFeatures",
      is_paying: "isPaying",
      plan: "plan"
    ]
  end
end
