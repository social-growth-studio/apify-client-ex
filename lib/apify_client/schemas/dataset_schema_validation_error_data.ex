defmodule ApifyClient.Schemas.DatasetSchemaValidationErrorData do
  @moduledoc """
  Provides struct and type for a Schemas.DatasetSchemaValidationErrorData
  """

  @type t :: %__MODULE__{invalid_items: [ApifyClient.Schemas.InvalidDatasetItem.t()]}

  defstruct [:invalid_items]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [invalid_items: [{ApifyClient.Schemas.InvalidDatasetItem, :t}]]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [invalid_items: "invalidItems"]
  end
end
