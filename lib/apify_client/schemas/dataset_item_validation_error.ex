defmodule ApifyClient.Schemas.DatasetItemValidationError do
  @moduledoc """
  Provides struct and type for a Schemas.DatasetItemValidationError
  """

  @type t :: %__MODULE__{
          instance_path: String.t() | nil,
          keyword: String.t() | nil,
          message: String.t() | nil,
          params: map | nil,
          schema_path: String.t() | nil
        }

  defstruct [:instance_path, :keyword, :message, :params, :schema_path]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      instance_path: :string,
      keyword: :string,
      message: :string,
      params: :map,
      schema_path: :string
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      instance_path: "instancePath",
      keyword: "keyword",
      message: "message",
      params: "params",
      schema_path: "schemaPath"
    ]
  end
end
