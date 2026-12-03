defmodule ApifyClient.Schemas.RunStorageIds do
  @moduledoc """
  Provides struct and type for a Schemas.RunStorageIds
  """

  @type t :: %__MODULE__{
          datasets: ApifyClient.Schemas.RunStorageIdsDatasets.t() | nil,
          key_value_stores: ApifyClient.Schemas.RunStorageIdsKeyValueStores.t() | nil,
          request_queues: ApifyClient.Schemas.RunStorageIdsRequestQueues.t() | nil
        }

  defstruct [:datasets, :key_value_stores, :request_queues]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      datasets: {ApifyClient.Schemas.RunStorageIdsDatasets, :t},
      key_value_stores: {ApifyClient.Schemas.RunStorageIdsKeyValueStores, :t},
      request_queues: {ApifyClient.Schemas.RunStorageIdsRequestQueues, :t}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [datasets: "datasets", key_value_stores: "keyValueStores", request_queues: "requestQueues"]
  end
end
