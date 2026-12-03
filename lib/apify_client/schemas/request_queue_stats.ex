defmodule ApifyClient.Schemas.RequestQueueStats do
  @moduledoc """
  Provides struct and type for a Schemas.RequestQueueStats
  """

  @type t :: %__MODULE__{
          delete_count: integer | nil,
          head_item_read_count: integer | nil,
          read_count: integer | nil,
          storage_bytes: integer | nil,
          write_count: integer | nil
        }

  defstruct [:delete_count, :head_item_read_count, :read_count, :storage_bytes, :write_count]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      delete_count: :integer,
      head_item_read_count: :integer,
      read_count: :integer,
      storage_bytes: :integer,
      write_count: :integer
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      delete_count: "deleteCount",
      head_item_read_count: "headItemReadCount",
      read_count: "readCount",
      storage_bytes: "storageBytes",
      write_count: "writeCount"
    ]
  end
end
