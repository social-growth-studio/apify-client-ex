defmodule ApifyClient.Schemas.StoreActor do
  @moduledoc """
  Provides struct and type for a Schemas.StoreActor
  """

  @type t :: %__MODULE__{
          badge: String.t() | nil,
          categories: [String.t()] | nil,
          current_pricing_info: ApifyClient.Schemas.CurrentPricingInfo.t() | nil,
          description: String.t() | nil,
          id: String.t(),
          input_schema: ApifyClient.Schemas.StoreActorInputSchema.t() | nil,
          is_verified: boolean | nil,
          name: String.t(),
          notice: String.t() | nil,
          picture_url: String.t() | nil,
          readme_summary: String.t() | nil,
          stats: ApifyClient.Schemas.StoreActorStats.t(),
          title: String.t(),
          url: String.t() | nil,
          user_full_name: String.t() | nil,
          user_picture_url: String.t() | nil,
          username: String.t()
        }

  defstruct [
    :badge,
    :categories,
    :current_pricing_info,
    :description,
    :id,
    :input_schema,
    :is_verified,
    :name,
    :notice,
    :picture_url,
    :readme_summary,
    :stats,
    :title,
    :url,
    :user_full_name,
    :user_picture_url,
    :username
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      badge: {:union, [:string, :null]},
      categories: {:union, [[:string], :null]},
      current_pricing_info: {ApifyClient.Schemas.CurrentPricingInfo, :t},
      description: {:union, [:string, :null]},
      id: :string,
      input_schema: {ApifyClient.Schemas.StoreActorInputSchema, :t},
      is_verified: :boolean,
      name: :string,
      notice: {:enum, ["NONE", "RESIDENTIAL_PROXY_REQUIRED", "UNDER_MAINTENANCE", nil]},
      picture_url: {:union, [:string, :null]},
      readme_summary: :string,
      stats: {ApifyClient.Schemas.StoreActorStats, :t},
      title: :string,
      url: {:union, [{:string, "uri"}, :null]},
      user_full_name: {:union, [:string, :null]},
      user_picture_url: {:union, [{:string, "uri"}, :null]},
      username: :string
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      badge: "badge",
      categories: "categories",
      current_pricing_info: "currentPricingInfo",
      description: "description",
      id: "id",
      input_schema: "inputSchema",
      is_verified: "isVerified",
      name: "name",
      notice: "notice",
      picture_url: "pictureUrl",
      readme_summary: "readmeSummary",
      stats: "stats",
      title: "title",
      url: "url",
      user_full_name: "userFullName",
      user_picture_url: "userPictureUrl",
      username: "username"
    ]
  end
end
