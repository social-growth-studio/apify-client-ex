defmodule ApifyClient.Schemas.KeyValueStoreKey do
  @moduledoc """
  Provides struct and type for a Schemas.KeyValueStoreKey
  """

  @type t :: %__MODULE__{key: String.t(), record_public_url: String.t(), size: integer}

  defstruct [:key, :record_public_url, :size]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [key: :string, record_public_url: {:string, "uri"}, size: :integer]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [key: "key", record_public_url: "recordPublicUrl", size: "size"]
  end
end
