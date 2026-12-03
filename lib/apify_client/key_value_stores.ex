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
end
