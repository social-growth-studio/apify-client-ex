defmodule ApifyClient.Schemas.WebhookCondition do
  @moduledoc """
  Provides struct and type for a Schemas.WebhookCondition
  """

  @type t :: %__MODULE__{
          actor_id: String.t() | nil,
          actor_run_id: String.t() | nil,
          actor_task_id: String.t() | nil
        }

  defstruct [:actor_id, :actor_run_id, :actor_task_id]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      actor_id: {:union, [:string, :null]},
      actor_run_id: {:union, [:string, :null]},
      actor_task_id: {:union, [:string, :null]}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [actor_id: "actorId", actor_run_id: "actorRunId", actor_task_id: "actorTaskId"]
  end
end
