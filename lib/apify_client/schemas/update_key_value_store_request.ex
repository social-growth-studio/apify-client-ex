defmodule ApifyClient.Schemas.UpdateKeyValueStoreRequest do
  @moduledoc """
  Provides struct and type for a Schemas.UpdateKeyValueStoreRequest
  """

  @type t :: %__MODULE__{general_access: String.t() | nil, name: String.t() | nil}

  defstruct [:general_access, :name]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      general_access:
        {:enum,
         [
           "ANYONE_WITH_ID_CAN_READ",
           "ANYONE_WITH_NAME_CAN_READ",
           "FOLLOW_USER_SETTING",
           "RESTRICTED"
         ]},
      name: {:union, [:string, :null]}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [general_access: "generalAccess", name: "name"]
  end
end
