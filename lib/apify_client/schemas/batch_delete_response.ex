defmodule ApifyClient.Schemas.BatchDeleteResponse do
  @moduledoc """
  Provides struct and type for a Schemas.BatchDeleteResponse
  """

  @type t :: %__MODULE__{data: ApifyClient.Schemas.BatchDeleteResult.t()}

  defstruct [:data]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [data: {ApifyClient.Schemas.BatchDeleteResult, :t}]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [data: "data"]
  end
end
