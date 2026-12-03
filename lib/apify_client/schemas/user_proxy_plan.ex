defmodule ApifyClient.Schemas.UserProxyPlan do
  @moduledoc """
  Provides struct and type for a Schemas.UserProxyPlan
  """

  @type t :: %__MODULE__{available_proxy_groups: map}

  defstruct [:available_proxy_groups]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [available_proxy_groups: :map]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [available_proxy_groups: "availableProxyGroups"]
  end
end
