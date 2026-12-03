defmodule ApifyClient.Schemas.FlatPricePerMonthActorPricingInfo do
  @moduledoc """
  Provides struct and type for a Schemas.FlatPricePerMonthActorPricingInfo
  """

  @type t :: %__MODULE__{
          apify_margin_percentage: number | nil,
          created_at: DateTime.t() | nil,
          force_contains_significant_price_change: boolean | nil,
          is_price_change_notification_suppressed: boolean | nil,
          notified_about_change_at: DateTime.t() | nil,
          notified_about_future_change_at: DateTime.t() | nil,
          notified_about_rental_to_ppe_price_change_at: DateTime.t() | nil,
          price_per_unit_usd: number | nil,
          pricing_model: String.t() | nil,
          reason_for_change: String.t() | nil,
          started_at: DateTime.t() | nil,
          trial_minutes: integer | nil
        }

  defstruct [
    :apify_margin_percentage,
    :created_at,
    :force_contains_significant_price_change,
    :is_price_change_notification_suppressed,
    :notified_about_change_at,
    :notified_about_future_change_at,
    :notified_about_rental_to_ppe_price_change_at,
    :price_per_unit_usd,
    :pricing_model,
    :reason_for_change,
    :started_at,
    :trial_minutes
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      apify_margin_percentage: :number,
      created_at: {:string, "date-time"},
      force_contains_significant_price_change: :boolean,
      is_price_change_notification_suppressed: :boolean,
      notified_about_change_at: {:union, [{:string, "date-time"}, :null]},
      notified_about_future_change_at: {:union, [{:string, "date-time"}, :null]},
      notified_about_rental_to_ppe_price_change_at: {:union, [{:string, "date-time"}, :null]},
      price_per_unit_usd: :number,
      pricing_model: {:const, "FLAT_PRICE_PER_MONTH"},
      reason_for_change: {:union, [:string, :null]},
      started_at: {:string, "date-time"},
      trial_minutes: :integer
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
      is_price_change_notification_suppressed: "isPriceChangeNotificationSuppressed",
      notified_about_change_at: "notifiedAboutChangeAt",
      notified_about_future_change_at: "notifiedAboutFutureChangeAt",
      notified_about_rental_to_ppe_price_change_at: "notifiedAboutRentalToPpePriceChangeAt",
      price_per_unit_usd: "pricePerUnitUsd",
      pricing_model: "pricingModel",
      reason_for_change: "reasonForChange",
      started_at: "startedAt",
      trial_minutes: "trialMinutes"
    ]
  end
end
