defmodule ApifyClient.Schemas.RequestToDeleteByUniqueKey do
  @moduledoc """
  Provides struct and type for a Schemas.RequestToDeleteByUniqueKey
  """

  @type t :: %__MODULE__{id: String.t() | nil, unique_key: String.t()}

  defstruct [:id, :unique_key]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [id: :string, unique_key: :string]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [id: "id", unique_key: "uniqueKey"]
  end
end
