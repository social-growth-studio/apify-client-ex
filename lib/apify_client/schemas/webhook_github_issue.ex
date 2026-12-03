defmodule ApifyClient.Schemas.WebhookGithubIssue do
  @moduledoc """
  Provides struct and type for a Schemas.WebhookGithubIssue
  """

  @type t :: %__MODULE__{
          body: String.t() | nil,
          repository: String.t() | nil,
          title: String.t() | nil,
          user_integration_id: String.t() | nil
        }

  defstruct [:body, :repository, :title, :user_integration_id]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [body: :string, repository: :string, title: :string, user_integration_id: :string]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      body: "body",
      repository: "repository",
      title: "title",
      user_integration_id: "userIntegrationId"
    ]
  end
end
