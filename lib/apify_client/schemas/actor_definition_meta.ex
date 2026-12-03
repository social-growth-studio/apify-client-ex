defmodule ApifyClient.Schemas.ActorDefinitionMeta do
  @moduledoc """
  Provides struct and type for a Schemas.ActorDefinitionMeta
  """

  @type t :: %__MODULE__{generated_by: String.t() | nil, template_id: String.t() | nil}

  defstruct [:generated_by, :template_id]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [generated_by: :string, template_id: :string]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [generated_by: "generatedBy", template_id: "templateId"]
  end
end
