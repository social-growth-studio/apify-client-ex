defmodule ApifyClient.Schemas.Limits do
  @moduledoc """
  Provides struct and type for a Schemas.Limits
  """

  @type t :: %__MODULE__{
          data_retention_days: integer,
          max_actor_count: integer,
          max_actor_memory_gbytes: number,
          max_actor_task_count: integer,
          max_concurrent_actor_jobs: integer,
          max_monthly_actor_compute_units: number,
          max_monthly_external_data_transfer_gbytes: number,
          max_monthly_proxy_serps: integer,
          max_monthly_residential_proxy_gbytes: number,
          max_monthly_unblocker_units: number | nil,
          max_monthly_usage_usd: number,
          max_schedule_count: integer | nil,
          max_team_account_seat_count: integer
        }

  defstruct [
    :data_retention_days,
    :max_actor_count,
    :max_actor_memory_gbytes,
    :max_actor_task_count,
    :max_concurrent_actor_jobs,
    :max_monthly_actor_compute_units,
    :max_monthly_external_data_transfer_gbytes,
    :max_monthly_proxy_serps,
    :max_monthly_residential_proxy_gbytes,
    :max_monthly_unblocker_units,
    :max_monthly_usage_usd,
    :max_schedule_count,
    :max_team_account_seat_count
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      data_retention_days: :integer,
      max_actor_count: :integer,
      max_actor_memory_gbytes: :number,
      max_actor_task_count: :integer,
      max_concurrent_actor_jobs: :integer,
      max_monthly_actor_compute_units: :number,
      max_monthly_external_data_transfer_gbytes: :number,
      max_monthly_proxy_serps: :integer,
      max_monthly_residential_proxy_gbytes: :number,
      max_monthly_unblocker_units: :number,
      max_monthly_usage_usd: :number,
      max_schedule_count: :integer,
      max_team_account_seat_count: :integer
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      data_retention_days: "dataRetentionDays",
      max_actor_count: "maxActorCount",
      max_actor_memory_gbytes: "maxActorMemoryGbytes",
      max_actor_task_count: "maxActorTaskCount",
      max_concurrent_actor_jobs: "maxConcurrentActorJobs",
      max_monthly_actor_compute_units: "maxMonthlyActorComputeUnits",
      max_monthly_external_data_transfer_gbytes: "maxMonthlyExternalDataTransferGbytes",
      max_monthly_proxy_serps: "maxMonthlyProxySerps",
      max_monthly_residential_proxy_gbytes: "maxMonthlyResidentialProxyGbytes",
      max_monthly_unblocker_units: "maxMonthlyUnblockerUnits",
      max_monthly_usage_usd: "maxMonthlyUsageUsd",
      max_schedule_count: "maxScheduleCount",
      max_team_account_seat_count: "maxTeamAccountSeatCount"
    ]
  end
end
