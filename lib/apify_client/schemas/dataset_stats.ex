defmodule ApifyClient.Schemas.DatasetStats do
  @moduledoc """
  Provides struct and type for a Schemas.DatasetStats
  """

  @type t :: %__MODULE__{
          inflated_bytes: integer | nil,
          read_count: integer | nil,
          storage_bytes: integer | nil,
          write_count: integer | nil
        }

  defstruct [:inflated_bytes, :read_count, :storage_bytes, :write_count]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      inflated_bytes: :integer,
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
      inflated_bytes: "inflatedBytes",
      read_count: "readCount",
      storage_bytes: "storageBytes",
      write_count: "writeCount"
    ]
  end
end
