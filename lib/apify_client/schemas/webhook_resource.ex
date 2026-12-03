defmodule ApifyClient.Schemas.WebhookResource do
  @moduledoc """
  Provides struct and type for a Schemas.WebhookResource
  """

  @type t :: %__MODULE__{
          action_type: String.t() | nil,
          condition: ApifyClient.Schemas.WebhookCondition.t(),
          created_at: DateTime.t(),
          description: String.t() | nil,
          do_not_retry: boolean | nil,
          event_types: [String.t()],
          github_issue: ApifyClient.Schemas.WebhookGithubIssue.t() | nil,
          google_drive: ApifyClient.Schemas.WebhookGoogleDrive.t() | nil,
          google_mail: ApifyClient.Schemas.WebhookGoogleMail.t() | nil,
          headers_template: String.t() | nil,
          id: String.t(),
          ignore_ssl_errors: boolean,
          is_ad_hoc: boolean | nil,
          is_apify_integration: boolean | nil,
          is_enabled: boolean | nil,
          last_dispatch: ApifyClient.Schemas.WebhookLastDispatch.t() | nil,
          modified_at: DateTime.t(),
          payload_template: String.t() | nil,
          request_url: String.t() | nil,
          should_interpolate_strings: boolean | nil,
          slack_message: ApifyClient.Schemas.WebhookSlackMessage.t() | nil,
          stats: ApifyClient.Schemas.WebhookStats.t() | nil,
          title: String.t() | nil,
          user_id: String.t()
        }

  defstruct [
    :action_type,
    :condition,
    :created_at,
    :description,
    :do_not_retry,
    :event_types,
    :github_issue,
    :google_drive,
    :google_mail,
    :headers_template,
    :id,
    :ignore_ssl_errors,
    :is_ad_hoc,
    :is_apify_integration,
    :is_enabled,
    :last_dispatch,
    :modified_at,
    :payload_template,
    :request_url,
    :should_interpolate_strings,
    :slack_message,
    :stats,
    :title,
    :user_id
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      action_type: :string,
      condition: {ApifyClient.Schemas.WebhookCondition, :t},
      created_at: {:string, "date-time"},
      description: {:union, [:string, :null]},
      do_not_retry: {:union, [:boolean, :null]},
      event_types: [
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
      github_issue: {ApifyClient.Schemas.WebhookGithubIssue, :t},
      google_drive: {ApifyClient.Schemas.WebhookGoogleDrive, :t},
      google_mail: {ApifyClient.Schemas.WebhookGoogleMail, :t},
      headers_template: {:union, [:string, :null]},
      id: :string,
      ignore_ssl_errors: :boolean,
      is_ad_hoc: {:union, [:boolean, :null]},
      is_apify_integration: {:union, [:boolean, :null]},
      is_enabled: :boolean,
      last_dispatch: {:union, [{ApifyClient.Schemas.WebhookLastDispatch, :t}, :null]},
      modified_at: {:string, "date-time"},
      payload_template: {:union, [:string, :null]},
      request_url: {:union, [{:string, "uri"}, :null]},
      should_interpolate_strings: {:union, [:boolean, :null]},
      slack_message: {ApifyClient.Schemas.WebhookSlackMessage, :t},
      stats: {:union, [{ApifyClient.Schemas.WebhookStats, :t}, :null]},
      title: {:union, [:string, :null]},
      user_id: :string
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      action_type: "actionType",
      condition: "condition",
      created_at: "createdAt",
      description: "description",
      do_not_retry: "doNotRetry",
      event_types: "eventTypes",
      github_issue: "githubIssue",
      google_drive: "googleDrive",
      google_mail: "googleMail",
      headers_template: "headersTemplate",
      id: "id",
      ignore_ssl_errors: "ignoreSslErrors",
      is_ad_hoc: "isAdHoc",
      is_apify_integration: "isApifyIntegration",
      is_enabled: "isEnabled",
      last_dispatch: "lastDispatch",
      modified_at: "modifiedAt",
      payload_template: "payloadTemplate",
      request_url: "requestUrl",
      should_interpolate_strings: "shouldInterpolateStrings",
      slack_message: "slackMessage",
      stats: "stats",
      title: "title",
      user_id: "userId"
    ]
  end
end
