defmodule ApifyClient.Schemas.DailyServiceUsage do
  @moduledoc """
  Provides struct and type for a Schemas.DailyServiceUsage
  """

  @type t :: %__MODULE__{date: DateTime.t(), service_usage: map, total_usage_credits_usd: number}

  defstruct [:date, :service_usage, :total_usage_credits_usd]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [date: {:string, "date-time"}, service_usage: :map, total_usage_credits_usd: :number]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [date: "date", service_usage: "serviceUsage", total_usage_credits_usd: "totalUsageCreditsUsd"]
  end
end
