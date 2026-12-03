defmodule ApifyClient.Schemas.ListOfEnvVarsResponse do
  @moduledoc """
  Provides struct and type for a Schemas.ListOfEnvVarsResponse
  """

  @type t :: %__MODULE__{data: ApifyClient.Schemas.ListOfEnvVars.t()}

  defstruct [:data]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [data: {ApifyClient.Schemas.ListOfEnvVars, :t}]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [data: "data"]
  end
end
