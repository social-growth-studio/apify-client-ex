defmodule ApifyClient.Schemas.ScheduleActionRunInput do
  @moduledoc """
  Provides struct and type for a Schemas.ScheduleActionRunInput
  """

  @type t :: %__MODULE__{body: String.t() | nil, content_type: String.t() | nil}

  defstruct [:body, :content_type]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [body: {:union, [:string, :null]}, content_type: {:union, [:string, :null]}]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [body: "body", content_type: "contentType"]
  end
end
