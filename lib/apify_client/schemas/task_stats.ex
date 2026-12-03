defmodule ApifyClient.Schemas.TaskStats do
  @moduledoc """
  Provides struct and type for a Schemas.TaskStats
  """

  @type t :: %__MODULE__{last_run_started_at: DateTime.t() | nil, total_runs: integer | nil}

  defstruct [:last_run_started_at, :total_runs]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [last_run_started_at: {:union, [{:string, "date-time"}, :null]}, total_runs: :integer]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [last_run_started_at: "lastRunStartedAt", total_runs: "totalRuns"]
  end
end
