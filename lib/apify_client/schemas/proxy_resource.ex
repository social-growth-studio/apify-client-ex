defmodule ApifyClient.Schemas.ProxyResource do
  @moduledoc """
  Provides struct and type for a Schemas.ProxyResource
  """

  @type t :: %__MODULE__{groups: [ApifyClient.Schemas.ProxyGroup.t()], password: String.t() | nil}

  defstruct [:groups, :password]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [groups: [{ApifyClient.Schemas.ProxyGroup, :t}], password: {:union, [:string, :null]}]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [groups: "groups", password: "password"]
  end
end
