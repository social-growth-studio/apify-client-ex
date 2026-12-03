defmodule ApifyClient.Schemas.ActorListItem do
  @moduledoc """
  Provides struct and type for a Schemas.ActorListItem
  """

  @type t :: %__MODULE__{
          created_at: DateTime.t(),
          id: String.t(),
          modified_at: DateTime.t(),
          name: String.t(),
          stats: ApifyClient.Schemas.ActorStats.t() | nil,
          title: String.t() | nil,
          username: String.t()
        }

  defstruct [:created_at, :id, :modified_at, :name, :stats, :title, :username]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      created_at: {:string, "date-time"},
      id: :string,
      modified_at: {:string, "date-time"},
      name: :string,
      stats: {:union, [{ApifyClient.Schemas.ActorStats, :t}, :null]},
      title: :string,
      username: :string
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      created_at: "createdAt",
      id: "id",
      modified_at: "modifiedAt",
      name: "name",
      stats: "stats",
      title: "title",
      username: "username"
    ]
  end
end
