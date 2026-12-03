defmodule ApifyClient.Schemas.WebhookStats do
  @moduledoc """
  Provides struct and type for a Schemas.WebhookStats
  """

  @type t :: %__MODULE__{total_dispatches: integer | nil}

  defstruct [:total_dispatches]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [total_dispatches: :integer]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [total_dispatches: "totalDispatches"]
  end
end
