defmodule ApifyClient.Schemas.DatasetResource do
  @moduledoc """
  Provides struct and type for a Schemas.DatasetResource
  """

  @type t :: %__MODULE__{
          accessed_at: DateTime.t(),
          act_id: String.t() | nil,
          act_run_id: String.t() | nil,
          clean_item_count: integer,
          console_url: String.t(),
          created_at: DateTime.t(),
          fields: [String.t()] | nil,
          general_access: String.t() | nil,
          id: String.t(),
          item_count: integer,
          items_public_url: String.t() | nil,
          modified_at: DateTime.t(),
          name: String.t() | nil,
          schema: map | nil,
          stats: ApifyClient.Schemas.DatasetStats.t() | nil,
          title: String.t() | nil,
          url_signing_secret_key: String.t() | nil,
          user_id: String.t()
        }

  defstruct [
    :accessed_at,
    :act_id,
    :act_run_id,
    :clean_item_count,
    :console_url,
    :created_at,
    :fields,
    :general_access,
    :id,
    :item_count,
    :items_public_url,
    :modified_at,
    :name,
    :schema,
    :stats,
    :title,
    :url_signing_secret_key,
    :user_id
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
      console_url: {:string, "uri"},
      created_at: {:string, "date-time"},
      fields: {:union, [[:string], :null]},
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
      items_public_url: {:string, "uri"},
      modified_at: {:string, "date-time"},
      name: {:union, [:string, :null]},
      schema: {:union, [:map, :null]},
      stats: {ApifyClient.Schemas.DatasetStats, :t},
      title: {:union, [:string, :null]},
      url_signing_secret_key: {:union, [:string, :null]},
      user_id: :string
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
      console_url: "consoleUrl",
      created_at: "createdAt",
      fields: "fields",
      general_access: "generalAccess",
      id: "id",
      item_count: "itemCount",
      items_public_url: "itemsPublicUrl",
      modified_at: "modifiedAt",
      name: "name",
      schema: "schema",
      stats: "stats",
      title: "title",
      url_signing_secret_key: "urlSigningSecretKey",
      user_id: "userId"
    ]
  end
end
