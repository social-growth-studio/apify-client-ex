defmodule ApifyClient.Schemas.MonthlyUsage do
  @moduledoc """
  Provides struct and type for a Schemas.MonthlyUsage
  """

  @type t :: %__MODULE__{
          daily_service_usages: [ApifyClient.Schemas.DailyServiceUsage.t()],
          monthly_service_usage: map,
          total_usage_credits_usd_after_volume_discount: number,
          total_usage_credits_usd_before_volume_discount: number,
          usage_cycle: ApifyClient.Schemas.UsageCycle.t()
        }

  defstruct [
    :daily_service_usages,
    :monthly_service_usage,
    :total_usage_credits_usd_after_volume_discount,
    :total_usage_credits_usd_before_volume_discount,
    :usage_cycle
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      daily_service_usages: [{ApifyClient.Schemas.DailyServiceUsage, :t}],
      monthly_service_usage: :map,
      total_usage_credits_usd_after_volume_discount: :number,
      total_usage_credits_usd_before_volume_discount: :number,
      usage_cycle: {ApifyClient.Schemas.UsageCycle, :t}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      daily_service_usages: "dailyServiceUsages",
      monthly_service_usage: "monthlyServiceUsage",
      total_usage_credits_usd_after_volume_discount: "totalUsageCreditsUsdAfterVolumeDiscount",
      total_usage_credits_usd_before_volume_discount: "totalUsageCreditsUsdBeforeVolumeDiscount",
      usage_cycle: "usageCycle"
    ]
  end
end
