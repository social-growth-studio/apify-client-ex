defmodule ApifyClient.Schemas.LockedRequestQueueHead do
  @moduledoc """
  Provides struct and type for a Schemas.LockedRequestQueueHead
  """

  @type t :: %__MODULE__{
          client_key: String.t() | nil,
          had_multiple_clients: boolean,
          items: [ApifyClient.Schemas.LockedRequestQueueHeadItem.t()],
          limit: integer,
          lock_secs: integer,
          queue_has_locked_requests: boolean | nil,
          queue_modified_at: DateTime.t()
        }

  defstruct [
    :client_key,
    :had_multiple_clients,
    :items,
    :limit,
    :lock_secs,
    :queue_has_locked_requests,
    :queue_modified_at
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      client_key: :string,
      had_multiple_clients: :boolean,
      items: [{ApifyClient.Schemas.LockedRequestQueueHeadItem, :t}],
      limit: :integer,
      lock_secs: :integer,
      queue_has_locked_requests: :boolean,
      queue_modified_at: {:string, "date-time"}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      client_key: "clientKey",
      had_multiple_clients: "hadMultipleClients",
      items: "items",
      limit: "limit",
      lock_secs: "lockSecs",
      queue_has_locked_requests: "queueHasLockedRequests",
      queue_modified_at: "queueModifiedAt"
    ]
  end
end
