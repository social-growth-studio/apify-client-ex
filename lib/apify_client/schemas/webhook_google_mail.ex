defmodule ApifyClient.Schemas.WebhookGoogleMail do
  @moduledoc """
  Provides struct and type for a Schemas.WebhookGoogleMail
  """

  @type t :: %__MODULE__{
          attachment_format: String.t() | nil,
          attachment_transformation: ApifyClient.Schemas.WebhookDatasetTransformation.t() | nil,
          body: String.t() | nil,
          email_to: [String.t()] | nil,
          subject: String.t() | nil,
          user_integration_id: String.t() | nil
        }

  defstruct [
    :attachment_format,
    :attachment_transformation,
    :body,
    :email_to,
    :subject,
    :user_integration_id
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      attachment_format: {:union, [:string, :null]},
      attachment_transformation: {ApifyClient.Schemas.WebhookDatasetTransformation, :t},
      body: :string,
      email_to: [:string],
      subject: :string,
      user_integration_id: :string
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      attachment_format: "attachmentFormat",
      attachment_transformation: "attachmentTransformation",
      body: "body",
      email_to: "emailTo",
      subject: "subject",
      user_integration_id: "userIntegrationId"
    ]
  end
end
