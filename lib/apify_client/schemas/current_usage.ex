defmodule ApifyClient.Schemas.CurrentUsage do
  @moduledoc """
  Provides struct and type for a Schemas.CurrentUsage
  """

  @type t :: %__MODULE__{
          active_actor_job_count: integer,
          actor_count: integer,
          actor_memory_gbytes: number,
          actor_task_count: integer,
          monthly_actor_compute_units: number,
          monthly_external_data_transfer_gbytes: number,
          monthly_proxy_serps: integer,
          monthly_residential_proxy_gbytes: number,
          monthly_unblocker_units: number | nil,
          monthly_usage_usd: number,
          schedule_count: integer | nil,
          team_account_seat_count: integer
        }

  defstruct [
    :active_actor_job_count,
    :actor_count,
    :actor_memory_gbytes,
    :actor_task_count,
    :monthly_actor_compute_units,
    :monthly_external_data_transfer_gbytes,
    :monthly_proxy_serps,
    :monthly_residential_proxy_gbytes,
    :monthly_unblocker_units,
    :monthly_usage_usd,
    :schedule_count,
    :team_account_seat_count
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      active_actor_job_count: :integer,
      actor_count: :integer,
      actor_memory_gbytes: :number,
      actor_task_count: :integer,
      monthly_actor_compute_units: :number,
      monthly_external_data_transfer_gbytes: :number,
      monthly_proxy_serps: :integer,
      monthly_residential_proxy_gbytes: :number,
      monthly_unblocker_units: :number,
      monthly_usage_usd: :number,
      schedule_count: :integer,
      team_account_seat_count: :integer
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      active_actor_job_count: "activeActorJobCount",
      actor_count: "actorCount",
      actor_memory_gbytes: "actorMemoryGbytes",
      actor_task_count: "actorTaskCount",
      monthly_actor_compute_units: "monthlyActorComputeUnits",
      monthly_external_data_transfer_gbytes: "monthlyExternalDataTransferGbytes",
      monthly_proxy_serps: "monthlyProxySerps",
      monthly_residential_proxy_gbytes: "monthlyResidentialProxyGbytes",
      monthly_unblocker_units: "monthlyUnblockerUnits",
      monthly_usage_usd: "monthlyUsageUsd",
      schedule_count: "scheduleCount",
      team_account_seat_count: "teamAccountSeatCount"
    ]
  end
end
