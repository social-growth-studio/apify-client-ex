defmodule ApifyClient.Schemas.TaskListItem do
  @moduledoc """
  Provides struct and type for a Schemas.TaskListItem
  """

  @type t :: %__MODULE__{
          act_id: String.t(),
          act_name: String.t() | nil,
          act_username: String.t() | nil,
          created_at: DateTime.t(),
          id: String.t(),
          is_public: boolean | nil,
          modified_at: DateTime.t(),
          name: String.t(),
          stats: ApifyClient.Schemas.TaskStats.t() | nil,
          title: String.t() | nil,
          user_id: String.t(),
          username: String.t() | nil
        }

  defstruct [
    :act_id,
    :act_name,
    :act_username,
    :created_at,
    :id,
    :is_public,
    :modified_at,
    :name,
    :stats,
    :title,
    :user_id,
    :username
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      act_id: :string,
      act_name: {:union, [:string, :null]},
      act_username: {:union, [:string, :null]},
      created_at: {:string, "date-time"},
      id: :string,
      is_public: :boolean,
      modified_at: {:string, "date-time"},
      name: :string,
      stats: {:union, [{ApifyClient.Schemas.TaskStats, :t}, :null]},
      title: {:union, [:string, :null]},
      user_id: :string,
      username: {:union, [:string, :null]}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      act_id: "actId",
      act_name: "actName",
      act_username: "actUsername",
      created_at: "createdAt",
      id: "id",
      is_public: "isPublic",
      modified_at: "modifiedAt",
      name: "name",
      stats: "stats",
      title: "title",
      user_id: "userId",
      username: "username"
    ]
  end
end
