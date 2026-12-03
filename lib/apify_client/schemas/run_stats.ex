defmodule ApifyClient.Schemas.RunStats do
  @moduledoc """
  Provides struct and type for a Schemas.RunStats
  """

  @type t :: %__MODULE__{
          compute_units: number | nil,
          cpu_avg_usage: number | nil,
          cpu_current_usage: number | nil,
          cpu_max_usage: number | nil,
          duration_millis: integer | nil,
          input_body_len: integer | nil,
          mem_avg_bytes: number | nil,
          mem_current_bytes: integer | nil,
          mem_max_bytes: integer | nil,
          metamorph: integer | nil,
          migration_count: integer | nil,
          net_rx_bytes: integer | nil,
          net_tx_bytes: integer | nil,
          reboot_count: integer | nil,
          restart_count: integer | nil,
          resurrect_count: integer | nil,
          run_time_secs: number | nil
        }

  defstruct [
    :compute_units,
    :cpu_avg_usage,
    :cpu_current_usage,
    :cpu_max_usage,
    :duration_millis,
    :input_body_len,
    :mem_avg_bytes,
    :mem_current_bytes,
    :mem_max_bytes,
    :metamorph,
    :migration_count,
    :net_rx_bytes,
    :net_tx_bytes,
    :reboot_count,
    :restart_count,
    :resurrect_count,
    :run_time_secs
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      compute_units: :number,
      cpu_avg_usage: :number,
      cpu_current_usage: :number,
      cpu_max_usage: :number,
      duration_millis: :integer,
      input_body_len: {:union, [:integer, :null]},
      mem_avg_bytes: :number,
      mem_current_bytes: :integer,
      mem_max_bytes: :integer,
      metamorph: :integer,
      migration_count: :integer,
      net_rx_bytes: :integer,
      net_tx_bytes: :integer,
      reboot_count: :integer,
      restart_count: :integer,
      resurrect_count: :integer,
      run_time_secs: :number
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      compute_units: "computeUnits",
      cpu_avg_usage: "cpuAvgUsage",
      cpu_current_usage: "cpuCurrentUsage",
      cpu_max_usage: "cpuMaxUsage",
      duration_millis: "durationMillis",
      input_body_len: "inputBodyLen",
      mem_avg_bytes: "memAvgBytes",
      mem_current_bytes: "memCurrentBytes",
      mem_max_bytes: "memMaxBytes",
      metamorph: "metamorph",
      migration_count: "migrationCount",
      net_rx_bytes: "netRxBytes",
      net_tx_bytes: "netTxBytes",
      reboot_count: "rebootCount",
      restart_count: "restartCount",
      resurrect_count: "resurrectCount",
      run_time_secs: "runTimeSecs"
    ]
  end
end
