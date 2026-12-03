defmodule ApifyClient.Schemas.RunMeta do
  @moduledoc """
  Provides struct and type for a Schemas.RunMeta
  """

  @type t :: %__MODULE__{
          actor_run_id: String.t() | nil,
          client_ip: String.t() | nil,
          origin: String.t(),
          schedule_id: String.t() | nil,
          scheduled_act2_id: String.t() | nil,
          scheduled_actor_task_id: String.t() | nil,
          scheduled_at: DateTime.t() | nil,
          user_agent: String.t() | nil,
          webhook_dispatch_id: String.t() | nil
        }

  defstruct [
    :actor_run_id,
    :client_ip,
    :origin,
    :schedule_id,
    :scheduled_act2_id,
    :scheduled_actor_task_id,
    :scheduled_at,
    :user_agent,
    :webhook_dispatch_id
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      actor_run_id: :string,
      client_ip: {:union, [:string, :null]},
      origin:
        {:enum,
         [
           "DEVELOPMENT",
           "WEB",
           "API",
           "SCHEDULER",
           "TEST",
           "WEBHOOK",
           "ACTOR",
           "CLI",
           "CI",
           "STANDBY",
           "MCP",
           "APIFY_AI"
         ]},
      schedule_id: {:union, [:string, :null]},
      scheduled_act2_id: :string,
      scheduled_actor_task_id: :string,
      scheduled_at: {:union, [{:string, "date-time"}, :null]},
      user_agent: {:union, [:string, :null]},
      webhook_dispatch_id: :string
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      actor_run_id: "actorRunId",
      client_ip: "clientIp",
      origin: "origin",
      schedule_id: "scheduleId",
      scheduled_act2_id: "scheduledAct2Id",
      scheduled_actor_task_id: "scheduledActorTaskId",
      scheduled_at: "scheduledAt",
      user_agent: "userAgent",
      webhook_dispatch_id: "webhookDispatchId"
    ]
  end
end
