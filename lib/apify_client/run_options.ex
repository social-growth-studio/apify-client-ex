defmodule ApifyClient.RunOptions do
  @moduledoc false

  # Options shared by starting Actors and tasks.

  alias ApifyClient.Client
  alias ApifyClient.Config
  alias ApifyClient.JSON

  @doc """
  Encodes a `:webhooks` list as the API expects it: base64-encoded JSON.
  """
  @spec encode_webhooks(keyword) :: keyword
  def encode_webhooks(opts) do
    case Keyword.get(opts, :webhooks) do
      webhooks when is_list(webhooks) ->
        %Config{json_library: json_library} = Client.config(opts)
        encoded = json_library |> JSON.encode!(webhooks) |> Base.encode64()
        Keyword.put(opts, :webhooks, encoded)

      _other ->
        opts
    end
  end

  @doc """
  Splits `opts` for a start-and-wait call: options for starting (without
  `:wait_for_finish`), and the connection options plus `:wait_secs` and
  `:poll_interval_ms` for waiting.
  """
  @spec split_call_opts(keyword) :: {keyword, keyword}
  def split_call_opts(opts) do
    {wait_opts, start_opts} = Keyword.split(opts, [:wait_secs, :poll_interval_ms])
    {Keyword.delete(start_opts, :wait_for_finish), Client.connection_opts(opts) ++ wait_opts}
  end

  @doc """
  Converts a `username/name` resource name (Actors, tasks) to the
  `username~name` form used in API paths.
  """
  @spec safe_id(String.t()) :: String.t()
  def safe_id(id) when is_binary(id), do: String.replace(id, "/", "~")
end
