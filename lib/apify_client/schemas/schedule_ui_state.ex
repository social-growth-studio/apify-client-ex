defmodule ApifyClient.Schemas.ScheduleUiState do
  @moduledoc """
  Provides struct and type for a Schemas.ScheduleUiState
  """

  @type t :: %__MODULE__{
          data: ApifyClient.Schemas.ScheduleUiStateData.t() | nil,
          version: integer | nil
        }

  defstruct [:data, :version]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [data: {ApifyClient.Schemas.ScheduleUiStateData, :t}, version: :integer]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [data: "data", version: "version"]
  end
end
