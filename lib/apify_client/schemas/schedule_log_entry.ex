defmodule ApifyClient.Schemas.ScheduleLogEntry do
  @moduledoc """
  Provides struct and type for a Schemas.ScheduleLogEntry
  """

  @type t :: %__MODULE__{created_at: DateTime.t(), level: String.t(), message: String.t()}

  defstruct [:created_at, :level, :message]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [created_at: {:string, "date-time"}, level: :string, message: :string]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [created_at: "createdAt", level: "level", message: "message"]
  end
end
