defmodule ApifyClient.Schemas.RequestLockInfo do
  @moduledoc """
  Provides struct and type for a Schemas.RequestLockInfo
  """

  @type t :: %__MODULE__{lock_expires_at: DateTime.t()}

  defstruct [:lock_expires_at]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [lock_expires_at: {:string, "date-time"}]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [lock_expires_at: "lockExpiresAt"]
  end
end
