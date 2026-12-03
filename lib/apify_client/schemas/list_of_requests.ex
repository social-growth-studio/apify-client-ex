defmodule ApifyClient.Schemas.ListOfRequests do
  @moduledoc """
  Provides struct and type for a Schemas.ListOfRequests
  """

  @type t :: %__MODULE__{
          cursor: String.t() | nil,
          exclusive_start_id: String.t() | nil,
          items: [ApifyClient.Schemas.RequestResource.t()],
          limit: integer,
          next_cursor: String.t() | nil
        }

  defstruct [:cursor, :exclusive_start_id, :items, :limit, :next_cursor]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      cursor: :string,
      exclusive_start_id: :string,
      items: [{ApifyClient.Schemas.RequestResource, :t}],
      limit: :integer,
      next_cursor: :string
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      cursor: "cursor",
      exclusive_start_id: "exclusiveStartId",
      items: "items",
      limit: "limit",
      next_cursor: "nextCursor"
    ]
  end
end
