defmodule ApifyClient.Schemas.ActorOAuthConnection do
  @moduledoc """
  Provides struct and type for a Schemas.ActorOAuthConnection
  """

  @type t :: %__MODULE__{
          _id: String.t(),
          actor_id: String.t(),
          created_at: DateTime.t(),
          credentials: ApifyClient.Schemas.ActorOAuthConnectionCredentials.t() | nil,
          modified_at: DateTime.t(),
          o_auth_provider_type: String.t()
        }

  defstruct [:_id, :actor_id, :created_at, :credentials, :modified_at, :o_auth_provider_type]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      _id: :string,
      actor_id: :string,
      created_at: {:string, "date-time"},
      credentials: {ApifyClient.Schemas.ActorOAuthConnectionCredentials, :t},
      modified_at: {:string, "date-time"},
      o_auth_provider_type: {:enum, ["CUSTOM", "GOOGLE"]}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      _id: "_id",
      actor_id: "actorId",
      created_at: "createdAt",
      credentials: "credentials",
      modified_at: "modifiedAt",
      o_auth_provider_type: "oAuthProviderType"
    ]
  end
end
