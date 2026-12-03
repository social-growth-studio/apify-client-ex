defmodule ApifyClient.Schemas.LockedRequestQueueHeadItem do
  @moduledoc """
  Provides struct and type for a Schemas.LockedRequestQueueHeadItem
  """

  @type t :: %__MODULE__{
          id: String.t(),
          lock_expires_at: DateTime.t(),
          method: map | nil,
          retry_count: integer | nil,
          unique_key: String.t(),
          url: String.t()
        }

  defstruct [:id, :lock_expires_at, :method, :retry_count, :unique_key, :url]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      id: :string,
      lock_expires_at: {:string, "date-time"},
      method: :map,
      retry_count: :integer,
      unique_key: :string,
      url: :string
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      id: "id",
      lock_expires_at: "lockExpiresAt",
      method: "method",
      retry_count: "retryCount",
      unique_key: "uniqueKey",
      url: "url"
    ]
  end
end
