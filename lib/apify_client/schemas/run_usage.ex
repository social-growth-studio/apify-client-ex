defmodule ApifyClient.Schemas.RunUsage do
  @moduledoc """
  Provides struct and type for a Schemas.RunUsage
  """

  @type t :: %__MODULE__{
          actor_compute_units: number | nil,
          data_transfer_external_gbytes: number | nil,
          data_transfer_internal_gbytes: number | nil,
          dataset_reads: integer | nil,
          dataset_writes: integer | nil,
          key_value_store_lists: integer | nil,
          key_value_store_reads: integer | nil,
          key_value_store_writes: integer | nil,
          proxy_residential_transfer_gbytes: number | nil,
          proxy_serps: integer | nil,
          proxy_unblocker_units: number | nil,
          request_queue_reads: integer | nil,
          request_queue_writes: integer | nil
        }

  defstruct [
    :actor_compute_units,
    :data_transfer_external_gbytes,
    :data_transfer_internal_gbytes,
    :dataset_reads,
    :dataset_writes,
    :key_value_store_lists,
    :key_value_store_reads,
    :key_value_store_writes,
    :proxy_residential_transfer_gbytes,
    :proxy_serps,
    :proxy_unblocker_units,
    :request_queue_reads,
    :request_queue_writes
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      actor_compute_units: {:union, [:number, :null]},
      data_transfer_external_gbytes: {:union, [:number, :null]},
      data_transfer_internal_gbytes: {:union, [:number, :null]},
      dataset_reads: {:union, [:integer, :null]},
      dataset_writes: {:union, [:integer, :null]},
      key_value_store_lists: {:union, [:integer, :null]},
      key_value_store_reads: {:union, [:integer, :null]},
      key_value_store_writes: {:union, [:integer, :null]},
      proxy_residential_transfer_gbytes: {:union, [:number, :null]},
      proxy_serps: {:union, [:integer, :null]},
      proxy_unblocker_units: {:union, [:number, :null]},
      request_queue_reads: {:union, [:integer, :null]},
      request_queue_writes: {:union, [:integer, :null]}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      actor_compute_units: "ACTOR_COMPUTE_UNITS",
      data_transfer_external_gbytes: "DATA_TRANSFER_EXTERNAL_GBYTES",
      data_transfer_internal_gbytes: "DATA_TRANSFER_INTERNAL_GBYTES",
      dataset_reads: "DATASET_READS",
      dataset_writes: "DATASET_WRITES",
      key_value_store_lists: "KEY_VALUE_STORE_LISTS",
      key_value_store_reads: "KEY_VALUE_STORE_READS",
      key_value_store_writes: "KEY_VALUE_STORE_WRITES",
      proxy_residential_transfer_gbytes: "PROXY_RESIDENTIAL_TRANSFER_GBYTES",
      proxy_serps: "PROXY_SERPS",
      proxy_unblocker_units: "PROXY_UNBLOCKER_UNITS",
      request_queue_reads: "REQUEST_QUEUE_READS",
      request_queue_writes: "REQUEST_QUEUE_WRITES"
    ]
  end
end
