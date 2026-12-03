defmodule ApifyClient.Schemas.StoreActorStats do
  @moduledoc """
  Provides struct and type for a Schemas.StoreActorStats
  """

  @type t :: %__MODULE__{
          actor_review_count: integer,
          actor_review_rating: number,
          total_runs: integer | nil,
          total_users: integer,
          total_users30_days: integer | nil,
          total_users7_days: integer | nil,
          total_users90_days: integer | nil
        }

  defstruct [
    :actor_review_count,
    :actor_review_rating,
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
      total_runs: "totalRuns",
      total_users: "totalUsers",
      total_users30_days: "totalUsers30Days",
      total_users7_days: "totalUsers7Days",
      total_users90_days: "totalUsers90Days"
    ]
  end
end
