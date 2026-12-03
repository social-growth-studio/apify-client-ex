defmodule ApifyClient.Schemas.WebhookGoogleDrive do
  @moduledoc """
  Provides struct and type for a Schemas.WebhookGoogleDrive
  """

  @type t :: %__MODULE__{
          filename: String.t() | nil,
          format: String.t() | nil,
          transformation: ApifyClient.Schemas.WebhookDatasetTransformation.t() | nil,
          user_integration_id: String.t() | nil
        }

  defstruct [:filename, :format, :transformation, :user_integration_id]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      filename: :string,
      format: {:union, [:string, :null]},
      transformation: {ApifyClient.Schemas.WebhookDatasetTransformation, :t},
      user_integration_id: :string
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      filename: "filename",
      format: "format",
      transformation: "transformation",
      user_integration_id: "userIntegrationId"
    ]
  end
end
