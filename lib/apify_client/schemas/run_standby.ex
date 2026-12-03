defmodule ApifyClient.Schemas.RunStandby do
  @moduledoc """
  Provides struct and type for a Schemas.RunStandby
  """

  @type t :: %__MODULE__{deployment: String.t()}

  defstruct [:deployment]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      deployment:
        {:enum,
         [
           "SINGLE_TENANT",
           "MULTI_TENANT_OWNER_PAID",
           "MULTI_TENANT_FREE_USERS",
           "MULTI_TENANT_PAYING_USERS"
         ]}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [deployment: "deployment"]
  end
end
