defmodule ApifyClient.Schemas.ExampleRunInput do
  @moduledoc """
  Provides struct and type for a Schemas.ExampleRunInput
  """

  @type t :: %__MODULE__{body: String.t() | nil, content_type: String.t() | nil}

  defstruct [:body, :content_type]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [body: :string, content_type: :string]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [body: "body", content_type: "contentType"]
  end
end
