defmodule ApifyClient.Schemas.WebhookLastDispatch do
  @moduledoc """
  Provides struct and type for a Schemas.WebhookLastDispatch
  """

  @type t :: %__MODULE__{
          finished_at: DateTime.t() | nil,
          removed_at: DateTime.t() | nil,
          status: String.t()
        }

  defstruct [:finished_at, :removed_at, :status]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      finished_at: {:union, [{:string, "date-time"}, :null]},
      removed_at: {:union, [{:string, "date-time"}, :null]},
      status: {:enum, ["ACTIVE", "SUCCEEDED", "FAILED"]}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [finished_at: "finishedAt", removed_at: "removedAt", status: "status"]
  end
end
