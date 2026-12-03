defmodule ApifyClient.Schemas.IntegrationTracking do
  @moduledoc """
  Provides struct and type for a Schemas.IntegrationTracking
  """

  @type t :: %__MODULE__{
          app_id: String.t() | nil,
          is_ai_tool: boolean | nil,
          platform: String.t() | nil
        }

  defstruct [:app_id, :is_ai_tool, :platform]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      app_id: {:union, [:string, :null]},
      is_ai_tool: :boolean,
      platform: {:union, [:string, :null]}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [app_id: "appId", is_ai_tool: "isAiTool", platform: "platform"]
  end
end
