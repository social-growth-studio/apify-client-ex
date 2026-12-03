defmodule ApifyClient.Schemas.ScheduleUiStateData do
  @moduledoc """
  Provides struct and type for a Schemas.ScheduleUiStateData
  """

  @type t :: %__MODULE__{cron_expression: String.t() | nil, timezone: String.t() | nil}

  defstruct [:cron_expression, :timezone]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [cron_expression: :string, timezone: :string]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [cron_expression: "cronExpression", timezone: "timezone"]
  end
end
