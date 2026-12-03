defmodule ApifyClient.Schemas.BuildListItem do
  @moduledoc """
  Provides struct and type for a Schemas.BuildListItem
  """

  @type t :: %__MODULE__{
          act_id: String.t() | nil,
          build_number: String.t(),
          build_number_int: integer | nil,
          finished_at: DateTime.t() | nil,
          id: String.t(),
          meta: ApifyClient.Schemas.BuildMeta.t() | nil,
          started_at: DateTime.t(),
          status: String.t(),
          usage_total_usd: number | nil,
          user_id: String.t() | nil
        }

  defstruct [
    :act_id,
    :build_number,
    :build_number_int,
    :finished_at,
    :id,
    :meta,
    :started_at,
    :status,
    :usage_total_usd,
    :user_id
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      act_id: :string,
      build_number: :string,
      build_number_int: :integer,
      finished_at: {:union, [{:string, "date-time"}, :null]},
      id: :string,
      meta: {ApifyClient.Schemas.BuildMeta, :t},
      started_at: {:string, "date-time"},
      status:
        {:enum,
         [
           "READY",
           "RUNNING",
           "SUCCEEDED",
           "FAILED",
           "TIMING-OUT",
           "TIMED-OUT",
           "ABORTING",
           "ABORTED"
         ]},
      usage_total_usd: :number,
      user_id: :string
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      act_id: "actId",
      build_number: "buildNumber",
      build_number_int: "buildNumberInt",
      finished_at: "finishedAt",
      id: "id",
      meta: "meta",
      started_at: "startedAt",
      status: "status",
      usage_total_usd: "usageTotalUsd",
      user_id: "userId"
    ]
  end
end
