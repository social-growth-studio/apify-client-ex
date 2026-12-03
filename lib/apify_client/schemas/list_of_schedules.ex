defmodule ApifyClient.Schemas.ListOfSchedules do
  @moduledoc """
  Provides struct and type for a Schemas.ListOfSchedules
  """

  @type t :: %__MODULE__{
          count: integer | nil,
          desc: boolean | nil,
          items: [ApifyClient.Schemas.ScheduleListItem.t()] | nil,
          limit: integer | nil,
          offset: integer | nil,
          total: integer | nil
        }

  defstruct [:count, :desc, :items, :limit, :offset, :total]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      count: :integer,
      desc: :boolean,
      items: [{ApifyClient.Schemas.ScheduleListItem, :t}],
      limit: :integer,
      offset: :integer,
      total: :integer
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
      total: "total"
    ]
  end
end
