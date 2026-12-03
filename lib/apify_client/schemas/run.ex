defmodule ApifyClient.Schemas.Run do
  @moduledoc """
  Provides struct and type for a Schemas.Run
  """

  @type t :: %__MODULE__{
          accounted_charged_event_counts: map | nil,
          act_id: String.t(),
          actor_task_id: String.t() | nil,
          build_id: String.t(),
          build_number: String.t() | nil,
          charged_event_counts: map | nil,
          console_url: String.t() | nil,
          container_url: String.t() | nil,
          created_by_organization_member_user_id: String.t() | nil,
          default_dataset_id: String.t(),
          default_key_value_store_id: String.t(),
          default_request_queue_id: String.t(),
          event_usage: map | nil,
          exit_code: integer | nil,
          external_charged_total_usd: number | nil,
          finished_at: DateTime.t() | nil,
          general_access: String.t() | nil,
          git_branch_name: String.t() | nil,
          id: String.t(),
          integration_tracking: ApifyClient.Schemas.IntegrationTracking.t() | nil,
          is_container_server_ready: boolean | nil,
          is_status_message_terminal: boolean | nil,
          meta: ApifyClient.Schemas.RunMeta.t(),
          metamorphs: [map] | nil,
          options: ApifyClient.Schemas.RunOptions.t(),
          output: map | nil,
          platform_usage_billing_model: String.t() | nil,
          pricing_info:
            ApifyClient.Schemas.FlatPricePerMonthActorPricingInfo.t()
            | ApifyClient.Schemas.FreeActorPricingInfo.t()
            | ApifyClient.Schemas.PayPerEventActorPricingInfo.t()
            | ApifyClient.Schemas.PricePerDatasetItemActorPricingInfo.t()
            | nil,
          standby: ApifyClient.Schemas.RunStandby.t() | nil,
          started_at: DateTime.t(),
          stats: ApifyClient.Schemas.RunStats.t(),
          status: String.t(),
          status_message: String.t() | nil,
          storage_ids: ApifyClient.Schemas.RunStorageIds.t() | nil,
          usage: ApifyClient.Schemas.RunUsage.t() | nil,
          usage_total_usd: number | nil,
          usage_usd: ApifyClient.Schemas.RunUsageUsd.t() | nil,
          user_id: String.t()
        }

  defstruct [
    :accounted_charged_event_counts,
    :act_id,
    :actor_task_id,
    :build_id,
    :build_number,
    :charged_event_counts,
    :console_url,
    :container_url,
    :created_by_organization_member_user_id,
    :default_dataset_id,
    :default_key_value_store_id,
    :default_request_queue_id,
    :event_usage,
    :exit_code,
    :external_charged_total_usd,
    :finished_at,
    :general_access,
    :git_branch_name,
    :id,
    :integration_tracking,
    :is_container_server_ready,
    :is_status_message_terminal,
    :meta,
    :metamorphs,
    :options,
    :output,
    :platform_usage_billing_model,
    :pricing_info,
    :standby,
    :started_at,
    :stats,
    :status,
    :status_message,
    :storage_ids,
    :usage,
    :usage_total_usd,
    :usage_usd,
    :user_id
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      accounted_charged_event_counts: {:union, [:map, :null]},
      act_id: :string,
      actor_task_id: {:union, [:string, :null]},
      build_id: :string,
      build_number: {:union, [:string, :null]},
      charged_event_counts: :map,
      console_url: {:string, "uri"},
      container_url: {:string, "uri"},
      created_by_organization_member_user_id: :string,
      default_dataset_id: :string,
      default_key_value_store_id: :string,
      default_request_queue_id: :string,
      event_usage: :map,
      exit_code: {:union, [:integer, :null]},
      external_charged_total_usd: :number,
      finished_at: {:union, [{:string, "date-time"}, :null]},
      general_access:
        {:union,
         [
           {:enum,
            [
              "ANYONE_WITH_ID_CAN_READ",
              "ANYONE_WITH_NAME_CAN_READ",
              "FOLLOW_USER_SETTING",
              "RESTRICTED"
            ]},
           :null
         ]},
      git_branch_name: {:union, [:string, :null]},
      id: :string,
      integration_tracking: {ApifyClient.Schemas.IntegrationTracking, :t},
      is_container_server_ready: {:union, [:boolean, :null]},
      is_status_message_terminal: {:union, [:boolean, :null]},
      meta: {ApifyClient.Schemas.RunMeta, :t},
      metamorphs: {:union, [[:map], :null]},
      options: {ApifyClient.Schemas.RunOptions, :t},
      output: :map,
      platform_usage_billing_model: :string,
      pricing_info:
        {:union,
         [
           {ApifyClient.Schemas.FlatPricePerMonthActorPricingInfo, :t},
           {ApifyClient.Schemas.FreeActorPricingInfo, :t},
           {ApifyClient.Schemas.PayPerEventActorPricingInfo, :t},
           {ApifyClient.Schemas.PricePerDatasetItemActorPricingInfo, :t}
         ]},
      standby: {:union, [{ApifyClient.Schemas.RunStandby, :t}, :null]},
      started_at: {:string, "date-time"},
      stats: {ApifyClient.Schemas.RunStats, :t},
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
      status_message: {:union, [:string, :null]},
      storage_ids: {ApifyClient.Schemas.RunStorageIds, :t},
      usage: {:union, [{ApifyClient.Schemas.RunUsage, :t}, :null]},
      usage_total_usd: {:union, [:number, :null]},
      usage_usd: {:union, [{ApifyClient.Schemas.RunUsageUsd, :t}, :null]},
      user_id: :string
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      accounted_charged_event_counts: "accountedChargedEventCounts",
      act_id: "actId",
      actor_task_id: "actorTaskId",
      build_id: "buildId",
      build_number: "buildNumber",
      charged_event_counts: "chargedEventCounts",
      console_url: "consoleUrl",
      container_url: "containerUrl",
      created_by_organization_member_user_id: "createdByOrganizationMemberUserId",
      default_dataset_id: "defaultDatasetId",
      default_key_value_store_id: "defaultKeyValueStoreId",
      default_request_queue_id: "defaultRequestQueueId",
      event_usage: "eventUsage",
      exit_code: "exitCode",
      external_charged_total_usd: "externalChargedTotalUsd",
      finished_at: "finishedAt",
      general_access: "generalAccess",
      git_branch_name: "gitBranchName",
      id: "id",
      integration_tracking: "integrationTracking",
      is_container_server_ready: "isContainerServerReady",
      is_status_message_terminal: "isStatusMessageTerminal",
      meta: "meta",
      metamorphs: "metamorphs",
      options: "options",
      output: "output",
      platform_usage_billing_model: "platformUsageBillingModel",
      pricing_info: "pricingInfo",
      standby: "standby",
      started_at: "startedAt",
      stats: "stats",
      status: "status",
      status_message: "statusMessage",
      storage_ids: "storageIds",
      usage: "usage",
      usage_total_usd: "usageTotalUsd",
      usage_usd: "usageUsd",
      user_id: "userId"
    ]
  end
end
