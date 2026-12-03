defmodule ApifyClient.Schemas.WebhookDispatchCalls do
  @moduledoc """
  Provides struct and type for a Schemas.WebhookDispatchCalls
  """

  @type t :: %__MODULE__{
          debug_post_message: map | nil,
          error_message: String.t() | nil,
          finished_at: DateTime.t() | nil,
          response_body: String.t() | nil,
          response_status: integer | nil,
          started_at: DateTime.t() | nil
        }

  defstruct [
    :debug_post_message,
    :error_message,
    :finished_at,
    :response_body,
    :response_status,
    :started_at
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      debug_post_message: :map,
      error_message: {:union, [:string, :null]},
      finished_at: {:union, [{:string, "date-time"}, :null]},
      response_body: {:union, [:string, :null]},
      response_status: {:union, [:integer, :null]},
      started_at: {:union, [{:string, "date-time"}, :null]}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      debug_post_message: "debugPostMessage",
      error_message: "errorMessage",
      finished_at: "finishedAt",
      response_body: "responseBody",
      response_status: "responseStatus",
      started_at: "startedAt"
    ]
  end
end
