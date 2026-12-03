defmodule ApifyClient.Schemas.ScheduleListItemActionRunActor do
  @moduledoc """
  Provides struct and type for a Schemas.ScheduleListItemActionRunActor
  """

  @type t :: %__MODULE__{actor_id: String.t(), id: String.t(), type: String.t()}

  defstruct [:actor_id, :id, :type]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [actor_id: :string, id: :string, type: {:const, "RUN_ACTOR"}]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [actor_id: "actorId", id: "id", type: "type"]
  end
end
