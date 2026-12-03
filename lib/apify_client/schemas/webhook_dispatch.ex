defmodule ApifyClient.Schemas.WebhookDispatch do
  @moduledoc """
  Provides struct and type for a Schemas.WebhookDispatch
  """

  @type t :: %__MODULE__{
          calls: [ApifyClient.Schemas.WebhookDispatchCalls.t()] | nil,
          created_at: DateTime.t(),
          event_data: ApifyClient.Schemas.EventData.t() | nil,
          event_type: String.t(),
          id: String.t(),
          status: String.t(),
          user_id: String.t(),
          webhook: ApifyClient.Schemas.WebhookDispatchWebhookSummary.t() | nil,
          webhook_id: String.t()
        }

  defstruct [
    :calls,
    :created_at,
    :event_data,
    :event_type,
    :id,
    :status,
    :user_id,
    :webhook,
    :webhook_id
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      calls: [{ApifyClient.Schemas.WebhookDispatchCalls, :t}],
      created_at: {:string, "date-time"},
      event_data: {:union, [{ApifyClient.Schemas.EventData, :t}, :null]},
      event_type:
        {:enum,
         [
           "ACTOR.BUILD.ABORTED",
           "ACTOR.BUILD.CREATED",
           "ACTOR.BUILD.FAILED",
           "ACTOR.BUILD.SUCCEEDED",
           "ACTOR.BUILD.TIMED_OUT",
           "ACTOR.RUN.ABORTED",
           "ACTOR.RUN.CREATED",
           "ACTOR.RUN.FAILED",
           "ACTOR.RUN.RESURRECTED",
           "ACTOR.RUN.SUCCEEDED",
           "ACTOR.RUN.TIMED_OUT",
           "TEST"
         ]},
      id: :string,
      status: {:enum, ["ACTIVE", "SUCCEEDED", "FAILED"]},
      user_id: :string,
      webhook: {:union, [{ApifyClient.Schemas.WebhookDispatchWebhookSummary, :t}, :null]},
      webhook_id: :string
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      calls: "calls",
      created_at: "createdAt",
      event_data: "eventData",
      event_type: "eventType",
      id: "id",
      status: "status",
      user_id: "userId",
      webhook: "webhook",
      webhook_id: "webhookId"
    ]
  end
end
