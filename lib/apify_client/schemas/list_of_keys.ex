defmodule ApifyClient.Schemas.ListOfKeys do
  @moduledoc """
  Provides struct and type for a Schemas.ListOfKeys
  """

  @type t :: %__MODULE__{
          count: integer,
          exclusive_start_key: String.t() | nil,
          is_truncated: boolean,
          items: [ApifyClient.Schemas.KeyValueStoreKey.t()],
          limit: integer,
          next_exclusive_start_key: String.t() | nil
        }

  defstruct [
    :count,
    :exclusive_start_key,
    :is_truncated,
    :items,
    :limit,
    :next_exclusive_start_key
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      count: :integer,
      exclusive_start_key: {:union, [:string, :null]},
      is_truncated: :boolean,
      items: [{ApifyClient.Schemas.KeyValueStoreKey, :t}],
      limit: :integer,
      next_exclusive_start_key: {:union, [:string, :null]}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      count: "count",
      exclusive_start_key: "exclusiveStartKey",
      is_truncated: "isTruncated",
      items: "items",
      limit: "limit",
      next_exclusive_start_key: "nextExclusiveStartKey"
    ]
  end
end
