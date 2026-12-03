defmodule ApifyClient.Schemas.UserPrivateInfo do
  @moduledoc """
  Provides struct and type for a Schemas.UserPrivateInfo
  """

  @type t :: %__MODULE__{
          created_at: DateTime.t() | nil,
          effective_platform_features: ApifyClient.Schemas.EffectivePlatformFeatures.t() | nil,
          email: String.t() | nil,
          id: String.t() | nil,
          is_paying: boolean | nil,
          organization_owner_user_id: String.t() | nil,
          plan: ApifyClient.Schemas.UserPlan.t() | nil,
          profile: ApifyClient.Schemas.UserProfile.t() | nil,
          proxy: ApifyClient.Schemas.ProxyResource.t() | nil,
          username: String.t()
        }

  defstruct [
    :created_at,
    :effective_platform_features,
    :email,
    :id,
    :is_paying,
    :organization_owner_user_id,
    :plan,
    :profile,
    :proxy,
    :username
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      created_at: {:string, "date-time"},
      effective_platform_features: {ApifyClient.Schemas.EffectivePlatformFeatures, :t},
      email: {:union, [{:string, "email"}, :null]},
      id: :string,
      is_paying: :boolean,
      organization_owner_user_id: {:union, [:string, :null]},
      plan: {ApifyClient.Schemas.UserPlan, :t},
      profile: {ApifyClient.Schemas.UserProfile, :t},
      proxy: {ApifyClient.Schemas.ProxyResource, :t},
      username: :string
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      created_at: "createdAt",
      effective_platform_features: "effectivePlatformFeatures",
      email: "email",
      id: "id",
      is_paying: "isPaying",
      organization_owner_user_id: "organizationOwnerUserId",
      plan: "plan",
      profile: "profile",
      proxy: "proxy",
      username: "username"
    ]
  end
end
