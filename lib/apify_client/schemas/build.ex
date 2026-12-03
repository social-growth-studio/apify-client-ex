defmodule ApifyClient.Schemas.Build do
  @moduledoc """
  Provides struct and type for a Schemas.Build
  """

  @type t :: %__MODULE__{
          act_id: String.t(),
          act_version: ApifyClient.Schemas.BuildActVersion.t() | nil,
          actor_definition: ApifyClient.Schemas.ActorDefinition.t() | nil,
          build_number: String.t(),
          changelog: String.t() | nil,
          created_by_organization_member_user_id: String.t() | nil,
          exit_code: integer | nil,
          finished_at: DateTime.t() | nil,
          git_branch_name: String.t() | nil,
          git_commit_id: String.t() | nil,
          id: String.t(),
          image_digest: String.t() | nil,
          input_schema: String.t() | nil,
          meta: ApifyClient.Schemas.BuildMeta.t(),
          options: ApifyClient.Schemas.BuildOptions.t() | nil,
          readme: String.t() | nil,
          started_at: DateTime.t(),
          stats: ApifyClient.Schemas.BuildStats.t() | nil,
          status: String.t(),
          usage: ApifyClient.Schemas.BuildUsage.t() | nil,
          usage_total_usd: number | nil,
          usage_usd: ApifyClient.Schemas.BuildUsage.t() | nil,
          user_id: String.t()
        }

  defstruct [
    :act_id,
    :act_version,
    :actor_definition,
    :build_number,
    :changelog,
    :created_by_organization_member_user_id,
    :exit_code,
    :finished_at,
    :git_branch_name,
    :git_commit_id,
    :id,
    :image_digest,
    :input_schema,
    :meta,
    :options,
    :readme,
    :started_at,
    :stats,
    :status,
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
      act_id: :string,
      act_version: {ApifyClient.Schemas.BuildActVersion, :t},
      actor_definition: {:union, [{ApifyClient.Schemas.ActorDefinition, :t}, :null]},
      build_number: :string,
      changelog: {:union, [:string, :null]},
      created_by_organization_member_user_id: :string,
      exit_code: {:union, [:integer, :null]},
      finished_at: {:union, [{:string, "date-time"}, :null]},
      git_branch_name: :string,
      git_commit_id: :string,
      id: :string,
      image_digest: {:union, [:string, :null]},
      input_schema: {:union, [:string, :null]},
      meta: {ApifyClient.Schemas.BuildMeta, :t},
      options: {:union, [{ApifyClient.Schemas.BuildOptions, :t}, :null]},
      readme: {:union, [:string, :null]},
      started_at: {:string, "date-time"},
      stats: {:union, [{ApifyClient.Schemas.BuildStats, :t}, :null]},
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
      usage: {:union, [{ApifyClient.Schemas.BuildUsage, :t}, :null]},
      usage_total_usd: {:union, [:number, :null]},
      usage_usd: {:union, [{ApifyClient.Schemas.BuildUsage, :t}, :null]},
      user_id: :string
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      act_id: "actId",
      act_version: "actVersion",
      actor_definition: "actorDefinition",
      build_number: "buildNumber",
      changelog: "changelog",
      created_by_organization_member_user_id: "createdByOrganizationMemberUserId",
      exit_code: "exitCode",
      finished_at: "finishedAt",
      git_branch_name: "gitBranchName",
      git_commit_id: "gitCommitId",
      id: "id",
      image_digest: "imageDigest",
      input_schema: "inputSchema",
      meta: "meta",
      options: "options",
      readme: "readme",
      started_at: "startedAt",
      stats: "stats",
      status: "status",
      usage: "usage",
      usage_total_usd: "usageTotalUsd",
      usage_usd: "usageUsd",
      user_id: "userId"
    ]
  end
end
