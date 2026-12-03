defmodule ApifyClient.Schemas.UpdateLimitsRequest do
  @moduledoc """
  Provides struct and type for a Schemas.UpdateLimitsRequest
  """

  @type t :: %__MODULE__{data_retention_days: integer | nil, max_monthly_usage_usd: number | nil}

  defstruct [:data_retention_days, :max_monthly_usage_usd]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [data_retention_days: :integer, max_monthly_usage_usd: :number]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [data_retention_days: "dataRetentionDays", max_monthly_usage_usd: "maxMonthlyUsageUsd"]
  end
end
