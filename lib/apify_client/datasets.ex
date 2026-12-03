defmodule ApifyClient.Datasets do
  @moduledoc """
  Dataset items: read, stream and push them.

      {:ok, items} = ApifyClient.Datasets.list_items(dataset_id, limit: 100, clean: true)

      ApifyClient.Datasets.stream_items(dataset_id)
      |> Stream.map(&Map.fetch!(&1, "url"))
      |> Enum.to_list()

  Items are returned as decoded JSON (maps with string keys), as the Actor
  stored them.

  Functions take the connection options described in `ApifyClient.Client`
  (`:token`, `:config`, ...) next to their own. For everything else about
  datasets, see `ApifyClient.API.Datasets` and `ApifyClient.API.Datasets.Items`.
  """

  alias ApifyClient.API.Datasets.Items
  alias ApifyClient.Error

  # The API's maximum page size.
  @default_page_size 1000

  @doc """
  Gets one page of items.

  With the default JSON format the items come back as a list of maps. With
  another `:format` (`"csv"`, `"xlsx"`, `"jsonl"`, `"html"`, `"xml"`, `"rss"`) the
  body comes back as a binary.

  ## Options

  The options of `ApifyClient.API.Datasets.Items.list/2`, among them:

    * `:offset`, `:limit` - the page (the API returns at most 1000 items per page)
    * `:clean` - leave out empty and hidden items and fields (`skip_empty` and
      `skip_hidden` together)
    * `:fields`, `:omit` - fields to include or leave out, as a list
    * `:desc` - newest items first
    * `:format` - see above
  """
  @spec list_items(String.t(), keyword) :: {:ok, [map] | binary} | {:error, Error.t()}
  def list_items(dataset_id, opts \\ []), do: Items.list(dataset_id, opts)

  @doc """
  Streams all items, fetching them page by page as the stream is consumed.

  Raises `ApifyClient.Error` if a page can't be fetched.

  ## Options

  The options of `list_items/2` (always in JSON format), where `:offset` and
  `:limit` apply to the whole stream, plus:

    * `:page_size` - items per request (default and maximum: 1000)
  """
  @spec stream_items(String.t(), keyword) :: Enumerable.t()
  def stream_items(dataset_id, opts \\ []) do
    {offset, opts} = Keyword.pop(opts, :offset, 0)
    {limit, opts} = Keyword.pop(opts, :limit)
    {page_size, opts} = Keyword.pop(opts, :page_size, @default_page_size)

    unless is_integer(page_size) and page_size > 0 do
      raise ArgumentError, ":page_size must be a positive integer, got: #{inspect(page_size)}"
    end

    unless is_nil(limit) or (is_integer(limit) and limit >= 0) do
      raise ArgumentError, ":limit must be a non-negative integer, got: #{inspect(limit)}"
    end

    opts = Keyword.delete(opts, :format)

    Stream.resource(
      fn -> {offset, limit} end,
      fn
        :done ->
          {:halt, :done}

        {_offset, 0} ->
          {:halt, :done}

        {offset, remaining} ->
          size = if remaining, do: min(page_size, remaining), else: page_size
          items = fetch_page!(dataset_id, offset, size, opts)
          remaining = if remaining, do: remaining - length(items)
          next = if length(items) < size, do: :done, else: {offset + length(items), remaining}
          {items, next}
      end,
      fn _state -> :ok end
    )
  end

  @doc """
  Adds items to a dataset: one item (a map) or a list of them.

  Items are sent as JSON with their keys as given.
  """
  @spec push_items(String.t(), map | [map], keyword) :: :ok | {:error, Error.t()}
  def push_items(dataset_id, items, opts \\ []) do
    with {:ok, _body} <- Items.create(dataset_id, items, opts), do: :ok
  end

  defp fetch_page!(dataset_id, offset, limit, opts) do
    case Items.list(dataset_id, Keyword.merge(opts, offset: offset, limit: limit)) do
      {:ok, items} when is_list(items) ->
        items

      {:ok, other} ->
        raise Error.new(:unknown_error, "Expected a list of items, got: #{inspect(other)}")

      {:error, error} ->
        raise error
    end
  end
end
