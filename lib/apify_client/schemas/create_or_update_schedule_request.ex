defmodule ApifyClient.Schemas.CreateOrUpdateScheduleRequest do
  @moduledoc """
  Provides struct and type for a Schemas.CreateOrUpdateScheduleRequest
  """

  @type t :: %__MODULE__{
          actions: [map] | nil,
          cron_expression: String.t() | nil,
          description: String.t() | nil,
          is_enabled: boolean | nil,
          is_exclusive: boolean | nil,
          name: String.t() | nil,
          notifications: ApifyClient.Schemas.ScheduleNotifications.t() | nil,
          timezone: String.t() | nil,
          title: String.t() | nil
        }

  defstruct [
    :actions,
    :cron_expression,
    :description,
    :is_enabled,
    :is_exclusive,
    :name,
    :notifications,
    :timezone,
    :title
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      actions: {:union, [[:map], :null]},
      cron_expression: {:union, [:string, :null]},
      description: {:union, [:string, :null]},
      is_enabled: {:union, [:boolean, :null]},
      is_exclusive: {:union, [:boolean, :null]},
      name: {:union, [:string, :null]},
      notifications: {ApifyClient.Schemas.ScheduleNotifications, :t},
      timezone: {:union, [:string, :null]},
      title: {:union, [:string, :null]}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      actions: "actions",
      cron_expression: "cronExpression",
      description: "description",
      is_enabled: "isEnabled",
      is_exclusive: "isExclusive",
      name: "name",
      notifications: "notifications",
      timezone: "timezone",
      title: "title"
    ]
  end
end
