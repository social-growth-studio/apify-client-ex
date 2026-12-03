defmodule ApifyClient.Schemas.CurrentPricingInfo do
  @moduledoc """
  Provides struct and type for a Schemas.CurrentPricingInfo
  """

  @type t :: %__MODULE__{
          apify_margin_percentage: number | nil,
          created_at: DateTime.t() | nil,
          force_contains_significant_price_change: boolean | nil,
          is_ppe_platform_usage_paid_by_user: boolean | nil,
          is_price_change_notification_suppressed: boolean | nil,
          minimal_max_total_charge_usd: number | nil,
          notified_about_change_at: DateTime.t() | nil,
          notified_about_future_change_at: DateTime.t() | nil,
          notified_about_rental_to_ppe_price_change_at: DateTime.t() | nil,
          price_per_unit_usd: number | nil,
          pricing_model: String.t(),
          pricing_per_event: map | nil,
          reason_for_change: String.t() | nil,
          started_at: DateTime.t() | nil,
          tiered_pricing: map | nil,
          trial_minutes: integer | nil,
          unit_name: String.t() | nil
        }

  defstruct [
    :apify_margin_percentage,
    :created_at,
    :force_contains_significant_price_change,
    :is_ppe_platform_usage_paid_by_user,
    :is_price_change_notification_suppressed,
    :minimal_max_total_charge_usd,
    :notified_about_change_at,
    :notified_about_future_change_at,
    :notified_about_rental_to_ppe_price_change_at,
    :price_per_unit_usd,
    :pricing_model,
    :pricing_per_event,
    :reason_for_change,
    :started_at,
    :tiered_pricing,
    :trial_minutes,
    :unit_name
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      apify_margin_percentage: :number,
      created_at: {:string, "date-time"},
      force_contains_significant_price_change: :boolean,
      is_ppe_platform_usage_paid_by_user: :boolean,
      is_price_change_notification_suppressed: :boolean,
      minimal_max_total_charge_usd: {:union, [:number, :null]},
      notified_about_change_at: {:union, [{:string, "date-time"}, :null]},
      notified_about_future_change_at: {:union, [{:string, "date-time"}, :null]},
      notified_about_rental_to_ppe_price_change_at: {:union, [{:string, "date-time"}, :null]},
      price_per_unit_usd: :number,
      pricing_model: :string,
      pricing_per_event: {:union, [:map, :null]},
      reason_for_change: {:union, [:string, :null]},
      started_at: {:string, "date-time"},
      tiered_pricing: :map,
      trial_minutes: {:union, [:integer, :null]},
      unit_name: :string
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      apify_margin_percentage: "apifyMarginPercentage",
      created_at: "createdAt",
      force_contains_significant_price_change: "forceContainsSignificantPriceChange",
      is_ppe_platform_usage_paid_by_user: "isPPEPlatformUsagePaidByUser",
      is_price_change_notification_suppressed: "isPriceChangeNotificationSuppressed",
      minimal_max_total_charge_usd: "minimalMaxTotalChargeUsd",
      notified_about_change_at: "notifiedAboutChangeAt",
      notified_about_future_change_at: "notifiedAboutFutureChangeAt",
      notified_about_rental_to_ppe_price_change_at: "notifiedAboutRentalToPpePriceChangeAt",
      price_per_unit_usd: "pricePerUnitUsd",
      pricing_model: "pricingModel",
      pricing_per_event: "pricingPerEvent",
      reason_for_change: "reasonForChange",
      started_at: "startedAt",
      tiered_pricing: "tieredPricing",
      trial_minutes: "trialMinutes",
      unit_name: "unitName"
    ]
  end
end
