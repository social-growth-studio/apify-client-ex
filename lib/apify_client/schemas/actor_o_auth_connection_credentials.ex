defmodule ApifyClient.Schemas.ActorOAuthConnectionCredentials do
  @moduledoc """
  Provides struct and type for a Schemas.ActorOAuthConnectionCredentials
  """

  @type t :: %__MODULE__{
          client_id: String.t() | nil,
          image_url: String.t() | nil,
          label: String.t() | nil,
          scope: String.t() | nil
        }

  defstruct [:client_id, :image_url, :label, :scope]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [client_id: :string, image_url: :string, label: :string, scope: :string]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [client_id: "clientId", image_url: "imageUrl", label: "label", scope: "scope"]
  end
end
