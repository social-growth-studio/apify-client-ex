defmodule ApifyClient.Schemas.DatasetSchemaValidationError do
  @moduledoc """
  Provides struct and type for a Schemas.DatasetSchemaValidationError
  """

  @type t :: %__MODULE__{
          data: ApifyClient.Schemas.DatasetSchemaValidationErrorData.t() | nil,
          message: String.t() | nil,
          type: String.t() | nil
        }

  defstruct [:data, :message, :type]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      data: {ApifyClient.Schemas.DatasetSchemaValidationErrorData, :t},
      message: :string,
      type: :string
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [data: "data", message: "message", type: "type"]
  end
end
