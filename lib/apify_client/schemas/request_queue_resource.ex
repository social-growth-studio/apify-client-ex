defmodule ApifyClient.Schemas.RequestQueueResource do
  @moduledoc """
  Provides struct and type for a Schemas.RequestQueueResource
  """

  @type t :: %__MODULE__{
          accessed_at: DateTime.t(),
          act_id: String.t() | nil,
          act_run_id: String.t() | nil,
          console_url: String.t(),
          created_at: DateTime.t(),
          general_access: String.t() | nil,
          had_multiple_clients: boolean,
          handled_request_count: integer,
          id: String.t(),
          modified_at: DateTime.t(),
          name: String.t() | nil,
          pending_request_count: integer,
          stats: ApifyClient.Schemas.RequestQueueStats.t() | nil,
          title: String.t() | nil,
          total_request_count: integer,
          user_id: String.t()
        }

  defstruct [
    :accessed_at,
    :act_id,
    :act_run_id,
    :console_url,
    :created_at,
    :general_access,
    :had_multiple_clients,
    :handled_request_count,
    :id,
    :modified_at,
    :name,
    :pending_request_count,
    :stats,
    :title,
    :total_request_count,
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
      had_multiple_clients: :boolean,
      handled_request_count: :integer,
      id: :string,
      modified_at: {:string, "date-time"},
      name: {:union, [:string, :null]},
      pending_request_count: :integer,
      stats: {ApifyClient.Schemas.RequestQueueStats, :t},
      title: {:union, [:string, :null]},
      total_request_count: :integer,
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
      console_url: "consoleUrl",
      created_at: "createdAt",
      general_access: "generalAccess",
      had_multiple_clients: "hadMultipleClients",
      handled_request_count: "handledRequestCount",
      id: "id",
      modified_at: "modifiedAt",
      name: "name",
      pending_request_count: "pendingRequestCount",
      stats: "stats",
      title: "title",
      total_request_count: "totalRequestCount",
      user_id: "userId"
    ]
  end
end
