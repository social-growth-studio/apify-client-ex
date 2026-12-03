defmodule ApifyClient.Schemas.ActorDefinition do
  @moduledoc """
  Provides struct and type for a Schemas.ActorDefinition
  """

  @type t :: %__MODULE__{
          actor_specification: 1 | nil,
          build_tag: String.t() | nil,
          changelog: String.t() | nil,
          default_memory_mbytes: integer | String.t() | nil,
          description: String.t() | nil,
          docker_context_dir: String.t() | nil,
          dockerfile: String.t() | nil,
          environment_variables: map | nil,
          input: map | nil,
          max_memory_mbytes: integer | nil,
          meta: ApifyClient.Schemas.ActorDefinitionMeta.t() | nil,
          min_memory_mbytes: integer | nil,
          name: String.t() | nil,
          output: map | nil,
          readme: String.t() | nil,
          storages: ApifyClient.Schemas.ActorDefinitionStorages.t() | nil,
          title: String.t() | nil,
          uses_standby_mode: boolean | nil,
          version: String.t() | nil,
          web_server_mcp_path: String.t() | nil,
          web_server_schema: map | nil
        }

  defstruct [
    :actor_specification,
    :build_tag,
    :changelog,
    :default_memory_mbytes,
    :description,
    :docker_context_dir,
    :dockerfile,
    :environment_variables,
    :input,
    :max_memory_mbytes,
    :meta,
    :min_memory_mbytes,
    :name,
    :output,
    :readme,
    :storages,
    :title,
    :uses_standby_mode,
    :version,
    :web_server_mcp_path,
    :web_server_schema
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      actor_specification: {:const, 1},
      build_tag: :string,
      changelog: {:union, [:string, :null]},
      default_memory_mbytes: {:union, [:integer, :string]},
      description: :string,
      docker_context_dir: :string,
      dockerfile: :string,
      environment_variables: :map,
      input: {:union, [:map, :null]},
      max_memory_mbytes: :integer,
      meta: {ApifyClient.Schemas.ActorDefinitionMeta, :t},
      min_memory_mbytes: :integer,
      name: :string,
      output: {:union, [:map, :null]},
      readme: {:union, [:string, :null]},
      storages: {ApifyClient.Schemas.ActorDefinitionStorages, :t},
      title: :string,
      uses_standby_mode: :boolean,
      version: :string,
      web_server_mcp_path: :string,
      web_server_schema: :map
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      actor_specification: "actorSpecification",
      build_tag: "buildTag",
      changelog: "changelog",
      default_memory_mbytes: "defaultMemoryMbytes",
      description: "description",
      docker_context_dir: "dockerContextDir",
      dockerfile: "dockerfile",
      environment_variables: "environmentVariables",
      input: "input",
      max_memory_mbytes: "maxMemoryMbytes",
      meta: "meta",
      min_memory_mbytes: "minMemoryMbytes",
      name: "name",
      output: "output",
      readme: "readme",
      storages: "storages",
      title: "title",
      uses_standby_mode: "usesStandbyMode",
      version: "version",
      web_server_mcp_path: "webServerMcpPath",
      web_server_schema: "webServerSchema"
    ]
  end
end
