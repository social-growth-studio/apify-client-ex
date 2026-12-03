defmodule ApifyClient.Schemas.DatasetListItem do
  @moduledoc """
  Provides struct and type for a Schemas.DatasetListItem
  """

  @type t :: %__MODULE__{
          accessed_at: DateTime.t(),
          act_id: String.t() | nil,
          act_run_id: String.t() | nil,
          clean_item_count: integer,
          created_at: DateTime.t(),
          general_access: String.t() | nil,
          id: String.t(),
          item_count: integer,
          modified_at: DateTime.t(),
          name: String.t() | nil,
          stats: ApifyClient.Schemas.DatasetStats.t() | nil,
          title: String.t() | nil,
          user_id: String.t(),
          username: String.t() | nil
        }

  defstruct [
    :accessed_at,
    :act_id,
    :act_run_id,
    :clean_item_count,
    :created_at,
    :general_access,
    :id,
    :item_count,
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
      accessed_at: {:string, "date-time"},
      act_id: {:union, [:string, :null]},
      act_run_id: {:union, [:string, :null]},
      clean_item_count: :integer,
      created_at: {:string, "date-time"},
      general_access:
        {:union,
         [
           {:enum,
            [
              "ANYONE_WITH_ID_CAN_READ",
              "ANYONE_WITH_NAME_CAN_READ",
              "FOLLOW_USER_SETTING",
              "RESTRICTED"
            ]},
           :null
         ]},
      id: :string,
      item_count: :integer,
      modified_at: {:string, "date-time"},
      name: {:union, [:string, :null]},
      stats: {ApifyClient.Schemas.DatasetStats, :t},
      title: {:union, [:string, :null]},
      user_id: :string,
      username: :string
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      accessed_at: "accessedAt",
      act_id: "actId",
      act_run_id: "actRunId",
      clean_item_count: "cleanItemCount",
      created_at: "createdAt",
      general_access: "generalAccess",
      id: "id",
      item_count: "itemCount",
      modified_at: "modifiedAt",
      name: "name",
      stats: "stats",
      title: "title",
      user_id: "userId",
      username: "username"
    ]
  end
end
