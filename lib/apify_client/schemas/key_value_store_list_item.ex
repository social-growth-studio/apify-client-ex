defmodule ApifyClient.Schemas.KeyValueStoreListItem do
  @moduledoc """
  Provides struct and type for a Schemas.KeyValueStoreListItem
  """

  @type t :: %__MODULE__{
          accessed_at: DateTime.t(),
          act_id: String.t() | nil,
          act_run_id: String.t() | nil,
          created_at: DateTime.t(),
          general_access: String.t() | nil,
          id: String.t(),
          modified_at: DateTime.t(),
          name: String.t() | nil,
          schema: map | String.t() | nil,
          stats: ApifyClient.Schemas.KeyValueStoreListStats.t() | nil,
          title: String.t() | nil,
          user_id: String.t() | nil,
          username: String.t() | nil
        }

  defstruct [
    :accessed_at,
    :act_id,
    :act_run_id,
    :created_at,
    :general_access,
    :id,
    :modified_at,
    :name,
    :schema,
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
      modified_at: {:string, "date-time"},
      name: {:union, [:string, :null]},
      schema: {:union, [:map, :string, :null]},
      stats: {ApifyClient.Schemas.KeyValueStoreListStats, :t},
      title: {:union, [:string, :null]},
      user_id: {:union, [:string, :null]},
      username: {:union, [:string, :null]}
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
      created_at: "createdAt",
      general_access: "generalAccess",
      id: "id",
      modified_at: "modifiedAt",
      name: "name",
      schema: "schema",
      stats: "stats",
      title: "title",
      user_id: "userId",
      username: "username"
    ]
  end
end
