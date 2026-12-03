defmodule ApifyClient.Schemas.AccountLimits do
  @moduledoc """
  Provides struct and type for a Schemas.AccountLimits
  """

  @type t :: %__MODULE__{
          current: ApifyClient.Schemas.CurrentUsage.t(),
          limits: ApifyClient.Schemas.Limits.t(),
          monthly_usage_cycle: ApifyClient.Schemas.UsageCycle.t()
        }

  defstruct [:current, :limits, :monthly_usage_cycle]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      current: {ApifyClient.Schemas.CurrentUsage, :t},
      limits: {ApifyClient.Schemas.Limits, :t},
      monthly_usage_cycle: {ApifyClient.Schemas.UsageCycle, :t}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [current: "current", limits: "limits", monthly_usage_cycle: "monthlyUsageCycle"]
  end
end
