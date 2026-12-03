defmodule ApifyClient.Schemas.FreeActorPricingInfo do
  @moduledoc """
  Provides struct and type for a Schemas.FreeActorPricingInfo
  """

  @type t :: %__MODULE__{
          apify_margin_percentage: number | nil,
          created_at: DateTime.t() | nil,
          force_contains_significant_price_change: boolean | nil,
          is_price_change_notification_suppressed: boolean | nil,
          notified_about_change_at: DateTime.t() | nil,
          notified_about_future_change_at: DateTime.t() | nil,
          notified_about_rental_to_ppe_price_change_at: DateTime.t() | nil,
          pricing_model: String.t() | nil,
          reason_for_change: String.t() | nil,
          started_at: DateTime.t() | nil
        }

  defstruct [
    :apify_margin_percentage,
    :created_at,
    :force_contains_significant_price_change,
    :is_price_change_notification_suppressed,
    :notified_about_change_at,
    :notified_about_future_change_at,
    :notified_about_rental_to_ppe_price_change_at,
    :pricing_model,
    :reason_for_change,
    :started_at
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
      pricing_model: {:const, "FREE"},
      reason_for_change: {:union, [:string, :null]},
      started_at: {:string, "date-time"}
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
      pricing_model: "pricingModel",
      reason_for_change: "reasonForChange",
      started_at: "startedAt"
    ]
  end
end
