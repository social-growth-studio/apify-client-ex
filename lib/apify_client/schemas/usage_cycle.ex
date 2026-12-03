defmodule ApifyClient.Schemas.UsageCycle do
  @moduledoc """
  Provides struct and type for a Schemas.UsageCycle
  """

  @type t :: %__MODULE__{end_at: DateTime.t(), start_at: DateTime.t()}

  defstruct [:end_at, :start_at]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [end_at: {:string, "date-time"}, start_at: {:string, "date-time"}]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [end_at: "endAt", start_at: "startAt"]
  end
end
