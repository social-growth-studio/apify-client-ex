defmodule ApifyClient.Schemas.RunOptions do
  @moduledoc """
  Provides struct and type for a Schemas.RunOptions
  """

  @type t :: %__MODULE__{
          build: String.t(),
          disk_mbytes: integer,
          is_max_total_charge_usd_set_by_user: boolean | nil,
          max_items: integer | nil,
          max_total_charge_usd: number | nil,
          memory_mbytes: integer,
          restart_on_error: boolean | nil,
          timeout_secs: integer
        }

  defstruct [
    :build,
    :disk_mbytes,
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
      build: :string,
      disk_mbytes: :integer,
      is_max_total_charge_usd_set_by_user: :boolean,
      max_items: {:union, [:integer, :null]},
      max_total_charge_usd: {:union, [:number, :null]},
      memory_mbytes: :integer,
      restart_on_error: {:union, [:boolean, :null]},
      timeout_secs: :integer
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      build: "build",
      disk_mbytes: "diskMbytes",
      is_max_total_charge_usd_set_by_user: "isMaxTotalChargeUsdSetByUser",
      max_items: "maxItems",
      max_total_charge_usd: "maxTotalChargeUsd",
      memory_mbytes: "memoryMbytes",
      restart_on_error: "restartOnError",
      timeout_secs: "timeoutSecs"
    ]
  end
end
