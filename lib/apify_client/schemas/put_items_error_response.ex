defmodule ApifyClient.Schemas.PutItemsErrorResponse do
  @moduledoc """
  Provides struct and type for a Schemas.PutItemsErrorResponse
  """

  @type t :: %__MODULE__{error: ApifyClient.Schemas.DatasetSchemaValidationError.t()}

  defstruct [:error]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [error: {ApifyClient.Schemas.DatasetSchemaValidationError, :t}]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [error: "error"]
  end
end
