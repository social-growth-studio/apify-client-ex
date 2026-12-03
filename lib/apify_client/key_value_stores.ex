defmodule ApifyClient.KeyValueStores do
  @moduledoc """
  Key-value store records: get, set and delete them.

      :ok = ApifyClient.KeyValueStores.put_record(store_id, "state", %{"page" => 2})
      {:ok, %{"page" => 2}} = ApifyClient.KeyValueStores.get_record(store_id, "state")

      :ok = ApifyClient.KeyValueStores.put_record(store_id, "shot", png, content_type: "image/png")
      {:ok, ^png} = ApifyClient.KeyValueStores.get_record(store_id, "shot")

  Functions take the connection options described in `ApifyClient.Client`
  (`:token`, `:config`, ...) next to their own. For everything else about
  key-value stores, see `ApifyClient.API.KeyValueStores` and the modules below it.
  """

  alias ApifyClient.API.KeyValueStores.Keys
  alias ApifyClient.API.KeyValueStores.Records
  alias ApifyClient.Error
  alias ApifyClient.Schemas.ListOfKeys

  # The API's maximum page size.
  @default_page_size 1000

  @doc """
  Gets a record's value.

  JSON records are decoded (maps with string keys); other records come back as
  the raw binary. A missing record is `{:error, %ApifyClient.Error{type:
  :not_found_error}}`.
  """
  @spec get_record(String.t(), String.t(), keyword) :: {:ok, term} | {:error, Error.t()}
  def get_record(store_id, key, opts \\ []),
    do: Records.get(store_id, key, opts)

  @doc """
  Whether a record exists.
  """
  @spec record_exists?(String.t(), String.t(), keyword) :: {:ok, boolean} | {:error, Error.t()}
  def record_exists?(store_id, key, opts \\ []) do
    case Records.head(store_id, key, opts) do
      :ok -> {:ok, true}
      {:error, %Error{type: :not_found_error}} -> {:ok, false}
      {:error, error} -> {:error, error}
    end
  end

  @doc """
  Sets a record.

  Maps and lists are stored as JSON. Binaries are stored as they are, as
  `text/plain; charset=utf-8` when valid UTF-8 and `application/octet-stream`
  otherwise, unless `:content_type` says otherwise.

  ## Options

    * `:content_type` - content type of the record
  """
  @spec put_record(String.t(), String.t(), term, keyword) :: :ok | {:error, Error.t()}
  def put_record(store_id, key, value, opts \\ []) do
    with {:ok, _body} <- Records.update(store_id, key, value, opts), do: :ok
  end

  @doc "Deletes a record."
  @spec delete_record(String.t(), String.t(), keyword) :: :ok | {:error, Error.t()}
  def delete_record(store_id, key, opts \\ []),
    do: Records.delete(store_id, key, opts)

  @doc """
  Lists record keys, one page at a time.

  ## Options

    * `:limit` - keys per page (at most 1000)
    * `:exclusive_start_key` - list keys after this one; pass the previous page's
      `next_exclusive_start_key` to get the next page
    * `:prefix` - only keys starting with this
    * `:collection` - only keys in this collection
  """
  @spec list_keys(String.t(), keyword) :: {:ok, ListOfKeys.t()} | {:error, Error.t()}
  def list_keys(store_id, opts \\ []), do: Keys.list(store_id, opts)

  @doc """
  Streams all keys of a store (`ApifyClient.Schemas.KeyValueStoreKey` structs,
  with `key` and `size`), fetching them page by page as the stream is consumed.

  Raises `ApifyClient.Error` if a page can't be fetched.

  ## Options

    * `:prefix` - only keys starting with this
    * `:collection` - only keys in this collection
    * `:exclusive_start_key` - start after this key
    * `:limit` - maximum number of keys in the whole stream (default: all)
    * `:page_size` - keys per request (default and maximum: 1000)
  """
  @spec stream_keys(String.t(), keyword) :: Enumerable.t()
  def stream_keys(store_id, opts \\ []) do
    {start_key, opts} = Keyword.pop(opts, :exclusive_start_key)
    {limit, opts} = Keyword.pop(opts, :limit)
    {page_size, opts} = Keyword.pop(opts, :page_size, @default_page_size)

    unless is_integer(page_size) and page_size > 0 do
      raise ArgumentError, ":page_size must be a positive integer, got: #{inspect(page_size)}"
    end

    unless is_nil(limit) or (is_integer(limit) and limit >= 0) do
      raise ArgumentError, ":limit must be a non-negative integer, got: #{inspect(limit)}"
    end

    Stream.resource(
      fn -> {start_key, limit} end,
      fn
        :done -> {:halt, :done}
        {_start_key, 0} -> {:halt, :done}
        {start_key, remaining} -> next_keys(store_id, opts, start_key, remaining, page_size)
      end,
      fn _state -> :ok end
    )
  end

  defp next_keys(store_id, opts, start_key, remaining, page_size) do
    size = if remaining, do: min(page_size, remaining), else: page_size
    page_opts = Keyword.merge(opts, limit: size, exclusive_start_key: start_key)

    case Keys.list(store_id, page_opts) do
      {:ok, %ListOfKeys{} = page} ->
        items = List.wrap(page.items)
        next = page.next_exclusive_start_key
        done? = page.is_truncated != true or is_nil(next) or items == []
        {items, if(done?, do: :done, else: {next, remaining && remaining - length(items)})}

      {:error, error} ->
        raise error
    end
  end
end
