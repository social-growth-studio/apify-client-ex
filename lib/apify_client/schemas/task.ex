defmodule ApifyClient.Schemas.Task do
  @moduledoc """
  Provides struct and type for a Schemas.Task
  """

  @type t :: %__MODULE__{
          act_id: String.t(),
          actor_standby: ApifyClient.Schemas.ActorStandby.t() | nil,
          created_at: DateTime.t(),
          description: String.t() | nil,
          id: String.t(),
          input: map | [map] | nil,
          is_public: boolean | nil,
          modified_at: DateTime.t(),
          name: String.t(),
          name_lower_case: String.t() | nil,
          options: ApifyClient.Schemas.TaskOptions.t() | nil,
          public_config: ApifyClient.Schemas.TaskPublicConfig.t() | nil,
          removed_at: DateTime.t() | nil,
          standby_url: String.t() | nil,
          stats: ApifyClient.Schemas.TaskStats.t() | nil,
          title: String.t() | nil,
          user_id: String.t(),
          username: String.t() | nil
        }

  defstruct [
    :act_id,
    :actor_standby,
    :created_at,
    :description,
    :id,
    :input,
    :is_public,
    :modified_at,
    :name,
    :name_lower_case,
    :options,
    :public_config,
    :removed_at,
    :standby_url,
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
      actor_standby: {:union, [{ApifyClient.Schemas.ActorStandby, :t}, :null]},
      created_at: {:string, "date-time"},
      description: {:union, [:string, :null]},
      id: :string,
      input: {:union, [:map, [:map], :null]},
      is_public: :boolean,
      modified_at: {:string, "date-time"},
      name: :string,
      name_lower_case: :string,
      options: {:union, [{ApifyClient.Schemas.TaskOptions, :t}, :null]},
      public_config: {:union, [{ApifyClient.Schemas.TaskPublicConfig, :t}, :null]},
      removed_at: {:union, [{:string, "date-time"}, :null]},
      standby_url: {:union, [{:string, "uri"}, :null]},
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
      actor_standby: "actorStandby",
      created_at: "createdAt",
      description: "description",
      id: "id",
      input: "input",
      is_public: "isPublic",
      modified_at: "modifiedAt",
      name: "name",
      name_lower_case: "nameLowerCase",
      options: "options",
      public_config: "publicConfig",
      removed_at: "removedAt",
      standby_url: "standbyUrl",
      stats: "stats",
      title: "title",
      user_id: "userId",
      username: "username"
    ]
  end
end
