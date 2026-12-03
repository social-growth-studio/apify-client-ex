defmodule ApifyClient.Schemas.WebhookDispatchWebhookSummary do
  @moduledoc """
  Provides struct and type for a Schemas.WebhookDispatchWebhookSummary
  """

  @type t :: %__MODULE__{
          _id: String.t() | nil,
          action_type: String.t() | nil,
          condition: ApifyClient.Schemas.WebhookCondition.t() | nil,
          github_issue: ApifyClient.Schemas.WebhookGithubIssue.t() | nil,
          google_drive: ApifyClient.Schemas.WebhookGoogleDrive.t() | nil,
          google_mail: ApifyClient.Schemas.WebhookGoogleMail.t() | nil,
          is_ad_hoc: boolean | nil,
          is_apify_integration: boolean | nil,
          request_url: String.t() | nil,
          slack_message: ApifyClient.Schemas.WebhookSlackMessage.t() | nil
        }

  defstruct [
    :_id,
    :action_type,
    :condition,
    :github_issue,
    :google_drive,
    :google_mail,
    :is_ad_hoc,
    :is_apify_integration,
    :request_url,
    :slack_message
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      _id: :string,
      action_type: :string,
      condition: {ApifyClient.Schemas.WebhookCondition, :t},
      github_issue: {ApifyClient.Schemas.WebhookGithubIssue, :t},
      google_drive: {ApifyClient.Schemas.WebhookGoogleDrive, :t},
      google_mail: {ApifyClient.Schemas.WebhookGoogleMail, :t},
      is_ad_hoc: :boolean,
      is_apify_integration: {:union, [:boolean, :null]},
      request_url: {:union, [{:string, "uri"}, :null]},
      slack_message: {ApifyClient.Schemas.WebhookSlackMessage, :t}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      _id: "_id",
      action_type: "actionType",
      condition: "condition",
      github_issue: "githubIssue",
      google_drive: "googleDrive",
      google_mail: "googleMail",
      is_ad_hoc: "isAdHoc",
      is_apify_integration: "isApifyIntegration",
      request_url: "requestUrl",
      slack_message: "slackMessage"
    ]
  end
end
