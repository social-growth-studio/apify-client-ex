defmodule ApifyClient.Schemas.UserProfile do
  @moduledoc """
  Provides struct and type for a Schemas.UserProfile
  """

  @type t :: %__MODULE__{
          bio: String.t() | nil,
          github_username: String.t() | nil,
          name: String.t() | nil,
          picture_url: String.t() | nil,
          readme: String.t() | nil,
          twitter_username: String.t() | nil,
          website_url: String.t() | nil
        }

  defstruct [
    :bio,
    :github_username,
    :name,
    :picture_url,
    :readme,
    :twitter_username,
    :website_url
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      bio: {:union, [:string, :null]},
      github_username: {:union, [:string, :null]},
      name: :string,
      picture_url: {:union, [{:string, "uri"}, :null]},
      readme: {:union, [:string, :null]},
      twitter_username: {:union, [:string, :null]},
      website_url: {:union, [{:string, "uri"}, :null]}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      bio: "bio",
      github_username: "githubUsername",
      name: "name",
      picture_url: "pictureUrl",
      readme: "readme",
      twitter_username: "twitterUsername",
      website_url: "websiteUrl"
    ]
  end
end
