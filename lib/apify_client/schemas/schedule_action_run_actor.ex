defmodule ApifyClient.Schemas.ScheduleActionRunActor do
  @moduledoc """
  Provides struct and type for a Schemas.ScheduleActionRunActor
  """

  @type t :: %__MODULE__{
          actor_id: String.t(),
          id: String.t(),
          run_input: ApifyClient.Schemas.ScheduleActionRunInput.t() | nil,
          run_options: ApifyClient.Schemas.TaskOptions.t() | nil,
          type: String.t()
        }

  defstruct [:actor_id, :id, :run_input, :run_options, :type]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      actor_id: :string,
      id: :string,
      run_input: {:union, [{ApifyClient.Schemas.ScheduleActionRunInput, :t}, :null]},
      run_options: {:union, [{ApifyClient.Schemas.TaskOptions, :t}, :null]},
      type: {:const, "RUN_ACTOR"}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      actor_id: "actorId",
      id: "id",
      run_input: "runInput",
      run_options: "runOptions",
      type: "type"
    ]
  end
end
