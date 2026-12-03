defmodule ApifyClient.Schemas.UnprocessedRequest do
  @moduledoc """
  Provides struct and type for a Schemas.UnprocessedRequest
  """

  @type t :: %__MODULE__{
          id: String.t() | nil,
          method: map | nil,
          unique_key: String.t(),
          url: String.t()
        }

  defstruct [:id, :method, :unique_key, :url]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [id: :string, method: :map, unique_key: :string, url: :string]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [id: "id", method: "method", unique_key: "uniqueKey", url: "url"]
  end
end
