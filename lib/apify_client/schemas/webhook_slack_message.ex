defmodule ApifyClient.Schemas.WebhookSlackMessage do
  @moduledoc """
  Provides struct and type for a Schemas.WebhookSlackMessage
  """

  @type t :: %__MODULE__{
          channel_id: String.t() | nil,
          message_template: String.t() | nil,
          user_integration_id: String.t() | nil
        }

  defstruct [:channel_id, :message_template, :user_integration_id]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [channel_id: :string, message_template: :string, user_integration_id: :string]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      channel_id: "channelId",
      message_template: "messageTemplate",
      user_integration_id: "userIntegrationId"
    ]
  end
end
