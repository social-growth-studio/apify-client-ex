defmodule ApifyClient.Schemas.InvalidDatasetItem do
  @moduledoc """
  Provides struct and type for a Schemas.InvalidDatasetItem
  """

  @type t :: %__MODULE__{
          item_position: integer | nil,
          validation_errors: [ApifyClient.Schemas.DatasetItemValidationError.t()] | nil
        }

  defstruct [:item_position, :validation_errors]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      item_position: :integer,
      validation_errors: [{ApifyClient.Schemas.DatasetItemValidationError, :t}]
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [item_position: "itemPosition", validation_errors: "validationErrors"]
  end
end
