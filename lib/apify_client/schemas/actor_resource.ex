defmodule ApifyClient.Schemas.ActorResource do
  @moduledoc """
  Provides struct and type for a Schemas.ActorResource
  """

  @type t :: %__MODULE__{
          actor_permission_level: String.t() | nil,
          actor_standby: ApifyClient.Schemas.ActorStandby.t() | nil,
          categories: [String.t()] | nil,
          created_at: DateTime.t(),
          default_run_options: ApifyClient.Schemas.DefaultRunOptions.t(),
          deployment_key: String.t() | nil,
          description: String.t() | nil,
          example_run_input: ApifyClient.Schemas.ExampleRunInput.t() | nil,
          has_no_dataset: boolean | nil,
          id: String.t(),
          is_critical: boolean | nil,
          is_deprecated: boolean | nil,
          is_generic: boolean | nil,
          is_public: boolean,
          is_source_code_hidden: boolean | nil,
          modified_at: DateTime.t(),
          name: String.t(),
          notice: String.t() | nil,
          picture_url: String.t() | nil,
          pricing_infos:
            [
              ApifyClient.Schemas.FlatPricePerMonthActorPricingInfo.t()
              | ApifyClient.Schemas.FreeActorPricingInfo.t()
              | ApifyClient.Schemas.PayPerEventActorPricingInfo.t()
              | ApifyClient.Schemas.PricePerDatasetItemActorPricingInfo.t()
            ]
            | nil,
          readme_summary: String.t() | nil,
          restart_on_error: boolean | nil,
          seo_description: String.t() | nil,
          seo_title: String.t() | nil,
          standby_url: String.t() | nil,
          stats: ApifyClient.Schemas.ActorStats.t(),
          tagged_builds: map | nil,
          title: String.t() | nil,
          user_id: String.t(),
          username: String.t(),
          versions: [ApifyClient.Schemas.Version.t()]
        }

  defstruct [
    :actor_permission_level,
    :actor_standby,
    :categories,
    :created_at,
    :default_run_options,
    :deployment_key,
    :description,
    :example_run_input,
    :has_no_dataset,
    :id,
    :is_critical,
    :is_deprecated,
    :is_generic,
    :is_public,
    :is_source_code_hidden,
    :modified_at,
    :name,
    :notice,
    :picture_url,
    :pricing_infos,
    :readme_summary,
    :restart_on_error,
    :seo_description,
    :seo_title,
    :standby_url,
    :stats,
    :tagged_builds,
    :title,
    :user_id,
    :username,
    :versions
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      actor_permission_level: {:enum, ["LIMITED_PERMISSIONS", "FULL_PERMISSIONS"]},
      actor_standby: {:union, [{ApifyClient.Schemas.ActorStandby, :t}, :null]},
      categories: {:union, [[:string], :null]},
      created_at: {:string, "date-time"},
      default_run_options: {ApifyClient.Schemas.DefaultRunOptions, :t},
      deployment_key: :string,
      description: {:union, [:string, :null]},
      example_run_input: {:union, [{ApifyClient.Schemas.ExampleRunInput, :t}, :null]},
      has_no_dataset: :boolean,
      id: :string,
      is_critical: :boolean,
      is_deprecated: {:union, [:boolean, :null]},
      is_generic: :boolean,
      is_public: :boolean,
      is_source_code_hidden: :boolean,
      modified_at: {:string, "date-time"},
      name: :string,
      notice: {:enum, ["NONE", "RESIDENTIAL_PROXY_REQUIRED", "UNDER_MAINTENANCE", nil]},
      picture_url: {:union, [:string, :null]},
      pricing_infos: [
        union: [
          {ApifyClient.Schemas.FlatPricePerMonthActorPricingInfo, :t},
          {ApifyClient.Schemas.FreeActorPricingInfo, :t},
          {ApifyClient.Schemas.PayPerEventActorPricingInfo, :t},
          {ApifyClient.Schemas.PricePerDatasetItemActorPricingInfo, :t}
        ]
      ],
      readme_summary: :string,
      restart_on_error: {:union, [:boolean, :null]},
      seo_description: {:union, [:string, :null]},
      seo_title: {:union, [:string, :null]},
      standby_url: {:union, [:string, :null]},
      stats: {ApifyClient.Schemas.ActorStats, :t},
      tagged_builds: {:union, [:map, :null]},
      title: {:union, [:string, :null]},
      user_id: :string,
      username: :string,
      versions: [{ApifyClient.Schemas.Version, :t}]
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      actor_permission_level: "actorPermissionLevel",
      actor_standby: "actorStandby",
      categories: "categories",
      created_at: "createdAt",
      default_run_options: "defaultRunOptions",
      deployment_key: "deploymentKey",
      description: "description",
      example_run_input: "exampleRunInput",
      has_no_dataset: "hasNoDataset",
      id: "id",
      is_critical: "isCritical",
      is_deprecated: "isDeprecated",
      is_generic: "isGeneric",
      is_public: "isPublic",
      is_source_code_hidden: "isSourceCodeHidden",
      modified_at: "modifiedAt",
      name: "name",
      notice: "notice",
      picture_url: "pictureUrl",
      pricing_infos: "pricingInfos",
      readme_summary: "readmeSummary",
      restart_on_error: "restartOnError",
      seo_description: "seoDescription",
      seo_title: "seoTitle",
      standby_url: "standbyUrl",
      stats: "stats",
      tagged_builds: "taggedBuilds",
      title: "title",
      user_id: "userId",
      username: "username",
      versions: "versions"
    ]
  end
end
