defmodule ApifyClient.Schemas.KeyValueStoreStats do
  @moduledoc """
  Provides struct and type for a Schemas.KeyValueStoreStats
  """

  @type t :: %__MODULE__{
          delete_count: integer | nil,
          list_count: integer | nil,
          read_count: integer | nil,
          s3_storage_bytes: integer | nil,
          storage_bytes: integer | nil,
          write_count: integer | nil
        }

  defstruct [
    :delete_count,
    :list_count,
    :read_count,
    :s3_storage_bytes,
    :storage_bytes,
    :write_count
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      delete_count: :integer,
      list_count: :integer,
      read_count: :integer,
      s3_storage_bytes: :integer,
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
      list_count: "listCount",
      read_count: "readCount",
      s3_storage_bytes: "s3StorageBytes",
      storage_bytes: "storageBytes",
      write_count: "writeCount"
    ]
  end
end
