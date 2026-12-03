defmodule ApifyClient.JSON.Native do
  @moduledoc """
  `ApifyClient.JSON` adapter for Elixir's built-in `JSON` module.

  This is the default adapter.
  """

  @behaviour ApifyClient.JSON

  @impl ApifyClient.JSON
  def encode_to_iodata!(term), do: JSON.encode_to_iodata!(term)

  @impl ApifyClient.JSON
  def decode(binary) do
    {:ok, JSON.decode!(binary)}
  rescue
    error in JSON.DecodeError -> {:error, error}
  end
end
