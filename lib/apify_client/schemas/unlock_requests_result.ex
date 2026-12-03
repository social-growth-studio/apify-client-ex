defmodule ApifyClient.Schemas.UnlockRequestsResult do
  @moduledoc """
  Provides struct and type for a Schemas.UnlockRequestsResult
  """

  @type t :: %__MODULE__{unlocked_count: integer}

  defstruct [:unlocked_count]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [unlocked_count: :integer]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [unlocked_count: "unlockedCount"]
  end
end
