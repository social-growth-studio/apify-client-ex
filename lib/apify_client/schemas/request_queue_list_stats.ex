defmodule ApifyClient.Schemas.RequestQueueListStats do
  @moduledoc """
  Provides struct and type for a Schemas.RequestQueueListStats
  """

  @type t :: %__MODULE__{
          delete_count: integer | nil,
          dynamodb_storage_bytes: integer | nil,
          head_item_read_count: integer | nil,
          read_count: integer | nil,
          s3_storage_bytes: integer | nil,
          write_count: integer | nil
        }

  defstruct [
    :delete_count,
    :dynamodb_storage_bytes,
    :head_item_read_count,
    :read_count,
    :s3_storage_bytes,
    :write_count
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      delete_count: :integer,
      dynamodb_storage_bytes: :integer,
      head_item_read_count: :integer,
      read_count: :integer,
      s3_storage_bytes: :integer,
      write_count: :integer
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      delete_count: "deleteCount",
      dynamodb_storage_bytes: "dynamodbStorageBytes",
      head_item_read_count: "headItemReadCount",
      read_count: "readCount",
      s3_storage_bytes: "s3StorageBytes",
      write_count: "writeCount"
    ]
  end
end
