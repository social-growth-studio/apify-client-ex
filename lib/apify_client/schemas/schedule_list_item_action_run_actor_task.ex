defmodule ApifyClient.Schemas.ScheduleListItemActionRunActorTask do
  @moduledoc """
  Provides struct and type for a Schemas.ScheduleListItemActionRunActorTask
  """

  @type t :: %__MODULE__{actor_task_id: String.t(), id: String.t(), type: String.t()}

  defstruct [:actor_task_id, :id, :type]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [actor_task_id: :string, id: :string, type: {:const, "RUN_ACTOR_TASK"}]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [actor_task_id: "actorTaskId", id: "id", type: "type"]
  end
end
