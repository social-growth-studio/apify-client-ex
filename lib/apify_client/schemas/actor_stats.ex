defmodule ApifyClient.Schemas.ActorStats do
  @moduledoc """
  Provides struct and type for a Schemas.ActorStats
  """

  @type t :: %__MODULE__{
          actor_review_count: integer | nil,
          actor_review_rating: number | nil,
          bookmark_count: integer | nil,
          last_run_started_at: DateTime.t() | nil,
          public_actor_run_stats30_days:
            ApifyClient.Schemas.ActorStatsPublicActorRunStats30Days.t() | nil,
          total_builds: integer | nil,
          total_metamorphs: integer | nil,
          total_runs: integer | nil,
          total_users: integer | nil,
          total_users30_days: integer | nil,
          total_users7_days: integer | nil,
          total_users90_days: integer | nil
        }

  defstruct [
    :actor_review_count,
    :actor_review_rating,
    :bookmark_count,
    :last_run_started_at,
    :public_actor_run_stats30_days,
    :total_builds,
    :total_metamorphs,
    :total_runs,
    :total_users,
    :total_users30_days,
    :total_users7_days,
    :total_users90_days
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      actor_review_count: :integer,
      actor_review_rating: :number,
      bookmark_count: :integer,
      last_run_started_at: {:string, "date-time"},
      public_actor_run_stats30_days:
        {ApifyClient.Schemas.ActorStatsPublicActorRunStats30Days, :t},
      total_builds: :integer,
      total_metamorphs: :integer,
      total_runs: :integer,
      total_users: :integer,
      total_users30_days: :integer,
      total_users7_days: :integer,
      total_users90_days: :integer
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      actor_review_count: "actorReviewCount",
      actor_review_rating: "actorReviewRating",
      bookmark_count: "bookmarkCount",
      last_run_started_at: "lastRunStartedAt",
      public_actor_run_stats30_days: "publicActorRunStats30Days",
      total_builds: "totalBuilds",
      total_metamorphs: "totalMetamorphs",
      total_runs: "totalRuns",
      total_users: "totalUsers",
      total_users30_days: "totalUsers30Days",
      total_users7_days: "totalUsers7Days",
      total_users90_days: "totalUsers90Days"
    ]
  end
end
