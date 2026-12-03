defmodule ApifyClient.Schemas.UpdateActorRequest do
  @moduledoc """
  Provides struct and type for a Schemas.UpdateActorRequest
  """

  @type t :: %__MODULE__{
          actor_permission_level: String.t() | nil,
          actor_standby: ApifyClient.Schemas.ActorStandby.t() | nil,
          categories: [String.t()] | nil,
          default_run_options: ApifyClient.Schemas.DefaultRunOptions.t() | nil,
          description: String.t() | nil,
          example_run_input: ApifyClient.Schemas.ExampleRunInput.t() | nil,
          is_deprecated: boolean | nil,
          is_public: boolean | nil,
          name: String.t() | nil,
          pricing_infos:
            [
              ApifyClient.Schemas.FlatPricePerMonthActorPricingInfo.t()
              | ApifyClient.Schemas.FreeActorPricingInfo.t()
              | ApifyClient.Schemas.PayPerEventActorPricingInfo.t()
              | ApifyClient.Schemas.PricePerDatasetItemActorPricingInfo.t()
            ]
            | nil,
          restart_on_error: boolean | nil,
          seo_description: String.t() | nil,
          seo_title: String.t() | nil,
          tagged_builds: map | nil,
          title: String.t() | nil,
          versions: [ApifyClient.Schemas.CreateVersionRequest.t()] | nil
        }

  defstruct [
    :actor_permission_level,
    :actor_standby,
    :categories,
    :default_run_options,
    :description,
    :example_run_input,
    :is_deprecated,
    :is_public,
    :name,
    :pricing_infos,
    :restart_on_error,
    :seo_description,
    :seo_title,
    :tagged_builds,
    :title,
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
      default_run_options: {:union, [{ApifyClient.Schemas.DefaultRunOptions, :t}, :null]},
      description: {:union, [:string, :null]},
      example_run_input: {:union, [{ApifyClient.Schemas.ExampleRunInput, :t}, :null]},
      is_deprecated: {:union, [:boolean, :null]},
      is_public: :boolean,
      name: :string,
      pricing_infos: [
        union: [
          {ApifyClient.Schemas.FlatPricePerMonthActorPricingInfo, :t},
          {ApifyClient.Schemas.FreeActorPricingInfo, :t},
          {ApifyClient.Schemas.PayPerEventActorPricingInfo, :t},
          {ApifyClient.Schemas.PricePerDatasetItemActorPricingInfo, :t}
        ]
      ],
      restart_on_error: :boolean,
      seo_description: {:union, [:string, :null]},
      seo_title: {:union, [:string, :null]},
      tagged_builds: {:union, [:map, :null]},
      title: {:union, [:string, :null]},
      versions: [{ApifyClient.Schemas.CreateVersionRequest, :t}]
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
      default_run_options: "defaultRunOptions",
      description: "description",
      example_run_input: "exampleRunInput",
      is_deprecated: "isDeprecated",
      is_public: "isPublic",
      name: "name",
      pricing_infos: "pricingInfos",
      restart_on_error: "restartOnError",
      seo_description: "seoDescription",
      seo_title: "seoTitle",
      tagged_builds: "taggedBuilds",
      title: "title",
      versions: "versions"
    ]
  end
end
