defmodule ApifyClient.Schemas.UserPublicInfo do
  @moduledoc """
  Provides struct and type for a Schemas.UserPublicInfo
  """

  @type t :: %__MODULE__{profile: ApifyClient.Schemas.UserProfile.t() | nil, username: String.t()}

  defstruct [:profile, :username]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [profile: {ApifyClient.Schemas.UserProfile, :t}, username: :string]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [profile: "profile", username: "username"]
  end
end
