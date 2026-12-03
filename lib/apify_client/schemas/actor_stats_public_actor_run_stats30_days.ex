defmodule ApifyClient.Schemas.ActorStatsPublicActorRunStats30Days do
  @moduledoc """
  Provides struct and type for a Schemas.ActorStatsPublicActorRunStats30Days
  """

  @type t :: %__MODULE__{
          aborted: integer | nil,
          failed: integer | nil,
          succeeded: integer | nil,
          timed_out: integer | nil,
          total: integer | nil
        }

  defstruct [:aborted, :failed, :succeeded, :timed_out, :total]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      aborted: :integer,
      failed: :integer,
      succeeded: :integer,
      timed_out: :integer,
      total: :integer
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      aborted: "ABORTED",
      failed: "FAILED",
      succeeded: "SUCCEEDED",
      timed_out: "TIMED-OUT",
      total: "TOTAL"
    ]
  end
end
