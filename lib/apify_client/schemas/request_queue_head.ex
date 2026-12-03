defmodule ApifyClient.Schemas.RequestQueueHead do
  @moduledoc """
  Provides struct and type for a Schemas.RequestQueueHead
  """

  @type t :: %__MODULE__{
          had_multiple_clients: boolean,
          items: [ApifyClient.Schemas.RequestQueueHeadItem.t()],
          limit: integer,
          queue_modified_at: DateTime.t()
        }

  defstruct [:had_multiple_clients, :items, :limit, :queue_modified_at]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      had_multiple_clients: :boolean,
      items: [{ApifyClient.Schemas.RequestQueueHeadItem, :t}],
      limit: :integer,
      queue_modified_at: {:string, "date-time"}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      had_multiple_clients: "hadMultipleClients",
      items: "items",
      limit: "limit",
      queue_modified_at: "queueModifiedAt"
    ]
  end
end
