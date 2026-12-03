defmodule ApifyClient.Schemas.ChargeRunRequest do
  @moduledoc """
  Provides struct and type for a Schemas.ChargeRunRequest
  """

  @type t :: %__MODULE__{count: integer, event_name: String.t(), request_id: String.t() | nil}

  defstruct [:count, :event_name, :request_id]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [count: :integer, event_name: :string, request_id: :string]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [count: "count", event_name: "eventName", request_id: "requestId"]
  end
end
