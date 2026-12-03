defmodule ApifyClient.Schemas.WebhookDatasetTransformation do
  @moduledoc """
  Provides struct and type for a Schemas.WebhookDatasetTransformation
  """

  @type t :: %__MODULE__{fields: [String.t()] | nil, omit: [String.t()] | nil}

  defstruct [:fields, :omit]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [fields: [:string], omit: [:string]]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [fields: "fields", omit: "omit"]
  end
end
