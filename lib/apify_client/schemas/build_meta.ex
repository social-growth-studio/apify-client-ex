defmodule ApifyClient.Schemas.BuildMeta do
  @moduledoc """
  Provides struct and type for a Schemas.BuildMeta
  """

  @type t :: %__MODULE__{
          actor_run_id: String.t() | nil,
          client_ip: String.t() | nil,
          github_actions_run_url: String.t() | nil,
          origin: String.t(),
          user_agent: String.t() | nil,
          webhook_dispatch_id: String.t() | nil
        }

  defstruct [
    :actor_run_id,
    :client_ip,
    :github_actions_run_url,
    :origin,
    :user_agent,
    :webhook_dispatch_id
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      actor_run_id: :string,
      client_ip: :string,
      github_actions_run_url: :string,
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
      user_agent: :string,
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
      github_actions_run_url: "githubActionsRunUrl",
      origin: "origin",
      user_agent: "userAgent",
      webhook_dispatch_id: "webhookDispatchId"
    ]
  end
end
