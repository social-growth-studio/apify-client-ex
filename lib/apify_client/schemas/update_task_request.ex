defmodule ApifyClient.Schemas.UpdateTaskRequest do
  @moduledoc """
  Provides struct and type for a Schemas.UpdateTaskRequest
  """

  @type t :: %__MODULE__{
          actor_standby: ApifyClient.Schemas.ActorStandby.t() | nil,
          description: String.t() | nil,
          input: map | [map] | nil,
          is_public: boolean | nil,
          name: String.t() | nil,
          options: ApifyClient.Schemas.TaskOptions.t() | nil,
          public_config: ApifyClient.Schemas.TaskPublicConfig.t() | nil,
          title: String.t() | nil
        }

  defstruct [
    :actor_standby,
    :description,
    :input,
    :is_public,
    :name,
    :options,
    :public_config,
    :title
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      actor_standby: {:union, [{ApifyClient.Schemas.ActorStandby, :t}, :null]},
      description: {:union, [:string, :null]},
      input: {:union, [:map, [:map], :null]},
      is_public: :boolean,
      name: :string,
      options: {:union, [{ApifyClient.Schemas.TaskOptions, :t}, :null]},
      public_config: {ApifyClient.Schemas.TaskPublicConfig, :t},
      title: {:union, [:string, :null]}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      actor_standby: "actorStandby",
      description: "description",
      input: "input",
      is_public: "isPublic",
      name: "name",
      options: "options",
      public_config: "publicConfig",
      title: "title"
    ]
  end
end
