defmodule ApifyClient.Schemas.RunListItem do
  @moduledoc """
  Provides struct and type for a Schemas.RunListItem
  """

  @type t :: %__MODULE__{
          act_id: String.t(),
          actor_task_id: String.t() | nil,
          build_id: String.t(),
          build_number: String.t() | nil,
          build_number_int: integer | nil,
          default_dataset_id: String.t(),
          default_key_value_store_id: String.t(),
          default_request_queue_id: String.t(),
          finished_at: DateTime.t() | nil,
          id: String.t(),
          meta: ApifyClient.Schemas.RunMeta.t(),
          standby: ApifyClient.Schemas.RunStandby.t() | nil,
          started_at: DateTime.t(),
          status: String.t(),
          usage_total_usd: number,
          user_id: String.t() | nil
        }

  defstruct [
    :act_id,
    :actor_task_id,
    :build_id,
    :build_number,
    :build_number_int,
    :default_dataset_id,
    :default_key_value_store_id,
    :default_request_queue_id,
    :finished_at,
    :id,
    :meta,
    :standby,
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
      actor_task_id: {:union, [:string, :null]},
      build_id: :string,
      build_number: :string,
      build_number_int: :integer,
      default_dataset_id: :string,
      default_key_value_store_id: :string,
      default_request_queue_id: :string,
      finished_at: {:union, [{:string, "date-time"}, :null]},
      id: :string,
      meta: {ApifyClient.Schemas.RunMeta, :t},
      standby: {:union, [{ApifyClient.Schemas.RunStandby, :t}, :null]},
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
      actor_task_id: "actorTaskId",
      build_id: "buildId",
      build_number: "buildNumber",
      build_number_int: "buildNumberInt",
      default_dataset_id: "defaultDatasetId",
      default_key_value_store_id: "defaultKeyValueStoreId",
      default_request_queue_id: "defaultRequestQueueId",
      finished_at: "finishedAt",
      id: "id",
      meta: "meta",
      standby: "standby",
      started_at: "startedAt",
      status: "status",
      usage_total_usd: "usageTotalUsd",
      user_id: "userId"
    ]
  end
end
