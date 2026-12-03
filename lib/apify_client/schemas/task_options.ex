defmodule ApifyClient.Schemas.TaskOptions do
  @moduledoc """
  Provides struct and type for a Schemas.TaskOptions
  """

  @type t :: %__MODULE__{
          build: String.t() | nil,
          force_permission_level: String.t() | nil,
          is_max_total_charge_usd_set_by_user: boolean | nil,
          max_items: integer | nil,
          max_total_charge_usd: number | nil,
          memory_mbytes: integer | nil,
          restart_on_error: boolean | nil,
          timeout_secs: integer | nil
        }

  defstruct [
    :build,
    :force_permission_level,
    :is_max_total_charge_usd_set_by_user,
    :max_items,
    :max_total_charge_usd,
    :memory_mbytes,
    :restart_on_error,
    :timeout_secs
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      build: {:union, [:string, :null]},
      force_permission_level:
        {:union, [{:enum, ["LIMITED_PERMISSIONS", "FULL_PERMISSIONS"]}, :null]},
      is_max_total_charge_usd_set_by_user: {:union, [:boolean, :null]},
      max_items: {:union, [:integer, :null]},
      max_total_charge_usd: {:union, [:number, :null]},
      memory_mbytes: {:union, [:integer, :null]},
      restart_on_error: {:union, [:boolean, :null]},
      timeout_secs: {:union, [:integer, :null]}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      build: "build",
      force_permission_level: "forcePermissionLevel",
      is_max_total_charge_usd_set_by_user: "isMaxTotalChargeUsdSetByUser",
      max_items: "maxItems",
      max_total_charge_usd: "maxTotalChargeUsd",
      memory_mbytes: "memoryMbytes",
      restart_on_error: "restartOnError",
      timeout_secs: "timeoutSecs"
    ]
  end
end
