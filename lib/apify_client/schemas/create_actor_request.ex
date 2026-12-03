defmodule ApifyClient.Schemas.CreateActorRequest do
  @moduledoc """
  Provides struct and type for a Schemas.CreateActorRequest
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
          restart_on_error: boolean | nil,
          seo_description: String.t() | nil,
          seo_title: String.t() | nil,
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
    :restart_on_error,
    :seo_description,
    :seo_title,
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
      default_run_options: {ApifyClient.Schemas.DefaultRunOptions, :t},
      description: {:union, [:string, :null]},
      example_run_input: {:union, [{ApifyClient.Schemas.ExampleRunInput, :t}, :null]},
      is_deprecated: {:union, [:boolean, :null]},
      is_public: :boolean,
      name: {:union, [:string, :null]},
      restart_on_error: :boolean,
      seo_description: {:union, [:string, :null]},
      seo_title: {:union, [:string, :null]},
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
      restart_on_error: "restartOnError",
      seo_description: "seoDescription",
      seo_title: "seoTitle",
      title: "title",
      versions: "versions"
    ]
  end
end
