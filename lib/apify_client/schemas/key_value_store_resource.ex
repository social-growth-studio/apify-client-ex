defmodule ApifyClient.Schemas.KeyValueStoreResource do
  @moduledoc """
  Provides struct and type for a Schemas.KeyValueStoreResource
  """

  @type t :: %__MODULE__{
          accessed_at: DateTime.t(),
          act_id: String.t() | nil,
          act_run_id: String.t() | nil,
          console_url: String.t() | nil,
          created_at: DateTime.t(),
          general_access: String.t() | nil,
          id: String.t(),
          keys_public_url: String.t() | nil,
          modified_at: DateTime.t(),
          name: String.t() | nil,
          records_public_url: String.t() | nil,
          schema: map | nil,
          stats: ApifyClient.Schemas.KeyValueStoreStats.t() | nil,
          title: String.t() | nil,
          url_signing_secret_key: String.t() | nil,
          user_id: String.t() | nil,
          username: String.t() | nil
        }

  defstruct [
    :accessed_at,
    :act_id,
    :act_run_id,
    :console_url,
    :created_at,
    :general_access,
    :id,
    :keys_public_url,
    :modified_at,
    :name,
    :records_public_url,
    :schema,
    :stats,
    :title,
    :url_signing_secret_key,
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
      console_url: {:string, "uri"},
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
      keys_public_url: {:string, "uri"},
      modified_at: {:string, "date-time"},
      name: {:union, [:string, :null]},
      records_public_url: {:string, "uri"},
      schema: {:union, [:map, :null]},
      stats: {ApifyClient.Schemas.KeyValueStoreStats, :t},
      title: {:union, [:string, :null]},
      url_signing_secret_key: {:union, [:string, :null]},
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
      console_url: "consoleUrl",
      created_at: "createdAt",
      general_access: "generalAccess",
      id: "id",
      keys_public_url: "keysPublicUrl",
      modified_at: "modifiedAt",
      name: "name",
      records_public_url: "recordsPublicUrl",
      schema: "schema",
      stats: "stats",
      title: "title",
      url_signing_secret_key: "urlSigningSecretKey",
      user_id: "userId",
      username: "username"
    ]
  end
end
