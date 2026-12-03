defmodule ApifyClient.Schemas.Schedule do
  @moduledoc """
  Provides struct and type for a Schemas.Schedule
  """

  @type t :: %__MODULE__{
          actions:
            [
              ApifyClient.Schemas.ScheduleActionRunActor.t()
              | ApifyClient.Schemas.ScheduleActionRunActorTask.t()
            ]
            | nil,
          created_at: DateTime.t() | nil,
          cron_expression: String.t() | nil,
          description: String.t() | nil,
          id: String.t() | nil,
          integration_tracking: ApifyClient.Schemas.IntegrationTracking.t() | nil,
          is_enabled: boolean | nil,
          is_exclusive: boolean | nil,
          last_run_at: DateTime.t() | nil,
          modified_at: DateTime.t() | nil,
          name: String.t() | nil,
          next_run_at: DateTime.t() | nil,
          notifications: ApifyClient.Schemas.ScheduleNotifications.t() | nil,
          timezone: String.t() | nil,
          title: String.t() | nil,
          ui_state: ApifyClient.Schemas.ScheduleUiState.t() | nil,
          user_id: String.t() | nil
        }

  defstruct [
    :actions,
    :created_at,
    :cron_expression,
    :description,
    :id,
    :integration_tracking,
    :is_enabled,
    :is_exclusive,
    :last_run_at,
    :modified_at,
    :name,
    :next_run_at,
    :notifications,
    :timezone,
    :title,
    :ui_state,
    :user_id
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      actions: [
        union: [
          {ApifyClient.Schemas.ScheduleActionRunActor, :t},
          {ApifyClient.Schemas.ScheduleActionRunActorTask, :t}
        ]
      ],
      created_at: {:string, "date-time"},
      cron_expression: :string,
      description: {:union, [:string, :null]},
      id: :string,
      integration_tracking: {ApifyClient.Schemas.IntegrationTracking, :t},
      is_enabled: :boolean,
      is_exclusive: :boolean,
      last_run_at: {:union, [{:string, "date-time"}, :null]},
      modified_at: {:string, "date-time"},
      name: :string,
      next_run_at: {:union, [{:string, "date-time"}, :null]},
      notifications: {ApifyClient.Schemas.ScheduleNotifications, :t},
      timezone: :string,
      title: {:union, [:string, :null]},
      ui_state: {:union, [{ApifyClient.Schemas.ScheduleUiState, :t}, :null]},
      user_id: :string
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      actions: "actions",
      created_at: "createdAt",
      cron_expression: "cronExpression",
      description: "description",
      id: "id",
      integration_tracking: "integrationTracking",
      is_enabled: "isEnabled",
      is_exclusive: "isExclusive",
      last_run_at: "lastRunAt",
      modified_at: "modifiedAt",
      name: "name",
      next_run_at: "nextRunAt",
      notifications: "notifications",
      timezone: "timezone",
      title: "title",
      ui_state: "uiState",
      user_id: "userId"
    ]
  end
end
