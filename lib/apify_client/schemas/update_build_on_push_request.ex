defmodule ApifyClient.Schemas.UpdateBuildOnPushRequest do
  @moduledoc """
  Provides struct and type for a Schemas.UpdateBuildOnPushRequest
  """

  @type t :: %__MODULE__{enabled: boolean, provider_id: String.t()}

  defstruct [:enabled, :provider_id]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [enabled: :boolean, provider_id: :string]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [enabled: "enabled", provider_id: "providerId"]
  end
end
