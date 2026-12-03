defmodule ApifyClient.Schemas.ScheduleNotifications do
  @moduledoc """
  Provides struct and type for a Schemas.ScheduleNotifications
  """

  @type t :: %__MODULE__{email: boolean | nil}

  defstruct [:email]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [email: :boolean]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [email: "email"]
  end
end
