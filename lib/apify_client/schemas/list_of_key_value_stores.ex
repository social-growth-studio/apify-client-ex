defmodule ApifyClient.Schemas.ListOfKeyValueStores do
  @moduledoc """
  Provides struct and type for a Schemas.ListOfKeyValueStores
  """

  @type t :: %__MODULE__{
          count: integer | nil,
          desc: boolean | nil,
          items: [ApifyClient.Schemas.KeyValueStoreListItem.t()] | nil,
          limit: integer | nil,
          offset: integer | nil,
          total: integer | nil,
          unnamed: boolean | nil
        }

  defstruct [:count, :desc, :items, :limit, :offset, :total, :unnamed]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      count: :integer,
      desc: :boolean,
      items: [{ApifyClient.Schemas.KeyValueStoreListItem, :t}],
      limit: :integer,
      offset: :integer,
      total: :integer,
      unnamed: :boolean
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      count: "count",
      desc: "desc",
      items: "items",
      limit: "limit",
      offset: "offset",
      total: "total",
      unnamed: "unnamed"
    ]
  end
end
