defmodule ApifyClient.Schemas.ProxyGroup do
  @moduledoc """
  Provides struct and type for a Schemas.ProxyGroup
  """

  @type t :: %__MODULE__{
          available_count: integer | nil,
          description: String.t() | nil,
          id: String.t() | nil,
          name: String.t()
        }

  defstruct [:available_count, :description, :id, :name]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      available_count: :integer,
      description: {:union, [:string, :null]},
      id: :string,
      name: :string
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [available_count: "availableCount", description: "description", id: "id", name: "name"]
  end
end
