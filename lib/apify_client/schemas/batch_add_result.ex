defmodule ApifyClient.Schemas.BatchAddResult do
  @moduledoc """
  Provides struct and type for a Schemas.BatchAddResult
  """

  @type t :: %__MODULE__{
          processed_requests: [ApifyClient.Schemas.AddedRequest.t()],
          unprocessed_requests: [ApifyClient.Schemas.UnprocessedRequest.t()]
        }

  defstruct [:processed_requests, :unprocessed_requests]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      processed_requests: [{ApifyClient.Schemas.AddedRequest, :t}],
      unprocessed_requests: [{ApifyClient.Schemas.UnprocessedRequest, :t}]
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [processed_requests: "processedRequests", unprocessed_requests: "unprocessedRequests"]
  end
end
