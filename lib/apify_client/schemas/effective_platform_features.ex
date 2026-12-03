defmodule ApifyClient.Schemas.EffectivePlatformFeatures do
  @moduledoc """
  Provides struct and type for a Schemas.EffectivePlatformFeatures
  """

  @type t :: %__MODULE__{
          actors: ApifyClient.Schemas.EffectivePlatformFeature.t(),
          actors_public_all: ApifyClient.Schemas.EffectivePlatformFeature.t(),
          actors_public_developer: ApifyClient.Schemas.EffectivePlatformFeature.t(),
          proxy: ApifyClient.Schemas.EffectivePlatformFeature.t(),
          proxy_external_access: ApifyClient.Schemas.EffectivePlatformFeature.t(),
          proxy_residential: ApifyClient.Schemas.EffectivePlatformFeature.t(),
          proxy_serps: ApifyClient.Schemas.EffectivePlatformFeature.t(),
          scheduler: ApifyClient.Schemas.EffectivePlatformFeature.t(),
          storage: ApifyClient.Schemas.EffectivePlatformFeature.t(),
          webhooks: ApifyClient.Schemas.EffectivePlatformFeature.t()
        }

  defstruct [
    :actors,
    :actors_public_all,
    :actors_public_developer,
    :proxy,
    :proxy_external_access,
    :proxy_residential,
    :proxy_serps,
    :scheduler,
    :storage,
    :webhooks
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      actors: {ApifyClient.Schemas.EffectivePlatformFeature, :t},
      actors_public_all: {ApifyClient.Schemas.EffectivePlatformFeature, :t},
      actors_public_developer: {ApifyClient.Schemas.EffectivePlatformFeature, :t},
      proxy: {ApifyClient.Schemas.EffectivePlatformFeature, :t},
      proxy_external_access: {ApifyClient.Schemas.EffectivePlatformFeature, :t},
      proxy_residential: {ApifyClient.Schemas.EffectivePlatformFeature, :t},
      proxy_serps: {ApifyClient.Schemas.EffectivePlatformFeature, :t},
      scheduler: {ApifyClient.Schemas.EffectivePlatformFeature, :t},
      storage: {ApifyClient.Schemas.EffectivePlatformFeature, :t},
      webhooks: {ApifyClient.Schemas.EffectivePlatformFeature, :t}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      actors: "ACTORS",
      actors_public_all: "ACTORS_PUBLIC_ALL",
      actors_public_developer: "ACTORS_PUBLIC_DEVELOPER",
      proxy: "PROXY",
      proxy_external_access: "PROXY_EXTERNAL_ACCESS",
      proxy_residential: "PROXY_RESIDENTIAL",
      proxy_serps: "PROXY_SERPS",
      scheduler: "SCHEDULER",
      storage: "STORAGE",
      webhooks: "WEBHOOKS"
    ]
  end
end
