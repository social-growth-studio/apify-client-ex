defmodule ApifyClient.Schemas.UpdateWebhookRequest do
  @moduledoc """
  Provides struct and type for a Schemas.UpdateWebhookRequest
  """

  @type t :: %__MODULE__{
          condition: ApifyClient.Schemas.WebhookCondition.t() | nil,
          description: String.t() | nil,
          do_not_retry: boolean | nil,
          event_types: [String.t()] | nil,
          headers_template: String.t() | nil,
          ignore_ssl_errors: boolean | nil,
          is_ad_hoc: boolean | nil,
          payload_template: String.t() | nil,
          request_url: String.t() | nil,
          should_interpolate_strings: boolean | nil
        }

  defstruct [
    :condition,
    :description,
    :do_not_retry,
    :event_types,
    :headers_template,
    :ignore_ssl_errors,
    :is_ad_hoc,
    :payload_template,
    :request_url,
    :should_interpolate_strings
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      condition: {:union, [{ApifyClient.Schemas.WebhookCondition, :t}, :null]},
      description: {:union, [:string, :null]},
      do_not_retry: {:union, [:boolean, :null]},
      event_types:
        {:union,
         [
           [
             enum: [
               "ACTOR.BUILD.ABORTED",
               "ACTOR.BUILD.CREATED",
               "ACTOR.BUILD.FAILED",
               "ACTOR.BUILD.SUCCEEDED",
               "ACTOR.BUILD.TIMED_OUT",
               "ACTOR.RUN.ABORTED",
               "ACTOR.RUN.CREATED",
               "ACTOR.RUN.FAILED",
               "ACTOR.RUN.RESURRECTED",
               "ACTOR.RUN.SUCCEEDED",
               "ACTOR.RUN.TIMED_OUT",
               "TEST"
             ]
           ],
           :null
         ]},
      headers_template: {:union, [:string, :null]},
      ignore_ssl_errors: {:union, [:boolean, :null]},
      is_ad_hoc: {:union, [:boolean, :null]},
      payload_template: {:union, [:string, :null]},
      request_url: {:union, [{:string, "uri"}, :null]},
      should_interpolate_strings: {:union, [:boolean, :null]}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      condition: "condition",
      description: "description",
      do_not_retry: "doNotRetry",
      event_types: "eventTypes",
      headers_template: "headersTemplate",
      ignore_ssl_errors: "ignoreSslErrors",
      is_ad_hoc: "isAdHoc",
      payload_template: "payloadTemplate",
      request_url: "requestUrl",
      should_interpolate_strings: "shouldInterpolateStrings"
    ]
  end
end
