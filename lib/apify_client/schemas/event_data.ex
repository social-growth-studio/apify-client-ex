defmodule ApifyClient.Schemas.EventData do
  @moduledoc """
  Provides struct and type for a Schemas.EventData
  """

  @type t :: %__MODULE__{
          actor_build_id: String.t() | nil,
          actor_id: String.t(),
          actor_run_id: String.t() | nil,
          actor_task_id: String.t() | nil
        }

  defstruct [:actor_build_id, :actor_id, :actor_run_id, :actor_task_id]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      actor_build_id: :string,
      actor_id: :string,
      actor_run_id: :string,
      actor_task_id: {:union, [:string, :null]}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      actor_build_id: "actorBuildId",
      actor_id: "actorId",
      actor_run_id: "actorRunId",
      actor_task_id: "actorTaskId"
    ]
  end
end
