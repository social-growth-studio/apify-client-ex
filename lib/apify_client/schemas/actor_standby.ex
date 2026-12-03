defmodule ApifyClient.Schemas.ActorStandby do
  @moduledoc """
  Provides struct and type for a Schemas.ActorStandby
  """

  @type t :: %__MODULE__{
          build: String.t() | nil,
          desired_requests_per_actor_run: integer | nil,
          disable_standby_fields_override: boolean | nil,
          idle_timeout_secs: integer | nil,
          is_console_auth_enabled: boolean | nil,
          is_enabled: boolean | nil,
          is_tokenless_enabled: boolean | nil,
          max_requests_per_actor_run: integer | nil,
          memory_mbytes: integer | nil,
          should_pass_actor_input: boolean | nil,
          tenancy: String.t() | nil
        }

  defstruct [
    :build,
    :desired_requests_per_actor_run,
    :disable_standby_fields_override,
    :idle_timeout_secs,
    :is_console_auth_enabled,
    :is_enabled,
    :is_tokenless_enabled,
    :max_requests_per_actor_run,
    :memory_mbytes,
    :should_pass_actor_input,
    :tenancy
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      build: {:union, [:string, :null]},
      desired_requests_per_actor_run: {:union, [:integer, :null]},
      disable_standby_fields_override: {:union, [:boolean, :null]},
      idle_timeout_secs: {:union, [:integer, :null]},
      is_console_auth_enabled: {:union, [:boolean, :null]},
      is_enabled: {:union, [:boolean, :null]},
      is_tokenless_enabled: {:union, [:boolean, :null]},
      max_requests_per_actor_run: {:union, [:integer, :null]},
      memory_mbytes: {:union, [:integer, :null]},
      should_pass_actor_input: {:union, [:boolean, :null]},
      tenancy: {:enum, ["SINGLE_TENANT", "MULTI_TENANT", nil]}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      build: "build",
      desired_requests_per_actor_run: "desiredRequestsPerActorRun",
      disable_standby_fields_override: "disableStandbyFieldsOverride",
      idle_timeout_secs: "idleTimeoutSecs",
      is_console_auth_enabled: "isConsoleAuthEnabled",
      is_enabled: "isEnabled",
      is_tokenless_enabled: "isTokenlessEnabled",
      max_requests_per_actor_run: "maxRequestsPerActorRun",
      memory_mbytes: "memoryMbytes",
      should_pass_actor_input: "shouldPassActorInput",
      tenancy: "tenancy"
    ]
  end
end
