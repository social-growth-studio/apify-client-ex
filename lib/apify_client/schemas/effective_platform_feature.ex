defmodule ApifyClient.Schemas.EffectivePlatformFeature do
  @moduledoc """
  Provides struct and type for a Schemas.EffectivePlatformFeature
  """

  @type t :: %__MODULE__{
          disabled_reason: String.t() | nil,
          disabled_reason_type: String.t() | nil,
          is_enabled: boolean,
          is_trial: boolean,
          trial_expiration_at: DateTime.t() | nil
        }

  defstruct [
    :disabled_reason,
    :disabled_reason_type,
    :is_enabled,
    :is_trial,
    :trial_expiration_at
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      disabled_reason: {:union, [:string, :null]},
      disabled_reason_type: {:union, [:string, :null]},
      is_enabled: :boolean,
      is_trial: :boolean,
      trial_expiration_at: {:union, [{:string, "date-time"}, :null]}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      disabled_reason: "disabledReason",
      disabled_reason_type: "disabledReasonType",
      is_enabled: "isEnabled",
      is_trial: "isTrial",
      trial_expiration_at: "trialExpirationAt"
    ]
  end
end
