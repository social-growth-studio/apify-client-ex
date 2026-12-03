defmodule ApifyClient.Schemas.StoreActorInputSchema do
  @moduledoc """
  Provides struct and type for a Schemas.StoreActorInputSchema
  """

  @type t :: %__MODULE__{properties: map, required: [String.t()] | nil, type: String.t()}

  defstruct [:properties, :required, :type]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [properties: :map, required: [:string], type: :string]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [properties: "properties", required: "required", type: "type"]
  end
end
