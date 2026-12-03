defmodule ApifyClient.Pagination do
  @moduledoc """
  Streams every item of a paginated list endpoint.

  Most list endpoints page with `offset` and `limit` and return the items in an
  `items` field (`ApifyClient.Schemas.ListOfRuns`,
  `ApifyClient.Schemas.ListOfDatasets`, ...). `stream/2` turns any of them into
  a lazy stream that fetches the next page when the stream needs it:

      # All runs of an Actor, newest first
      ApifyClient.Pagination.stream(&ApifyClient.API.Actors.Runs.list("apify~web-scraper", &1), desc: true)
      |> Enum.take(20)

      # All named datasets
      ApifyClient.Pagination.stream(&ApifyClient.API.Datasets.list/1, config: config)
      |> Enum.map(& &1.name)

  For dataset items use `ApifyClient.Datasets.stream_items/2`, and for
  key-value store keys, which page by key, `ApifyClient.KeyValueStores.stream_keys/2`.

  Some endpoints ignore `offset` for some options: the Store
  (`ApifyClient.API.Store.list/1`) does when `search` is given. The stream
  raises `ApifyClient.Error` when a page comes back from another offset than
  requested, instead of repeating the first page forever.
  """

  alias ApifyClient.Error

  # The API's maximum page size for most list endpoints.
  @default_page_size 1000

  @doc """
  Returns a stream of the items of all pages.

  `list` is called with a keyword list of options for each page: the options
  given here (connection options, filters such as `:desc` or `:status`) with
  `:offset` and `:limit` set for the page. It must return `{:ok, page}`, where
  `page` has an `items` field (or is the list of items itself), or
  `{:error, %ApifyClient.Error{}}`, which the stream raises.

  ## Options

    * `:offset` - number of items to skip at the start (default: 0)
    * `:limit` - maximum number of items in the whole stream (default: all)
    * `:page_size` - items per request (default: 1000)

  Other options are passed on to `list`.
  """
  @spec stream((keyword -> {:ok, term} | {:error, Error.t()}), keyword) :: Enumerable.t()
  def stream(list, opts \\ []) when is_function(list, 1) do
    {offset, opts} = Keyword.pop(opts, :offset, 0)
    {limit, opts} = Keyword.pop(opts, :limit)
    {page_size, opts} = Keyword.pop(opts, :page_size, @default_page_size)

    validate!(:offset, offset, 0)
    validate!(:page_size, page_size, 1)
    if limit, do: validate!(:limit, limit, 0)

    Stream.resource(
      fn -> {offset, limit} end,
      fn
        :done -> {:halt, :done}
        {_offset, 0} -> {:halt, :done}
        {offset, remaining} -> next_page(list, opts, offset, remaining, page_size)
      end,
      fn _state -> :ok end
    )
  end

  # A page shorter than requested is the last one. The pages' `total` isn't
  # used: some endpoints (the Store) report the page size there instead.
  defp next_page(list, opts, offset, remaining, page_size) do
    size = if remaining, do: min(page_size, remaining), else: page_size
    items = fetch_page!(list, Keyword.merge(opts, offset: offset, limit: size), offset)
    count = length(items)

    {items, if(count < size, do: :done, else: {offset + count, remaining && remaining - count})}
  end

  defp fetch_page!(list, opts, offset) do
    case list.(opts) do
      {:ok, items} when is_list(items) ->
        items

      # Some endpoints ignore `offset` for some options (the Store with
      # `search`); paging them would return the first page forever.
      {:ok, %{offset: returned}} when is_integer(returned) and returned != offset ->
        raise Error.new(
                :unknown_error,
                "The endpoint ignored offset=#{offset} (it returned offset #{returned}), " <>
                  "so it can't be paginated with these options"
              )

      {:ok, %{items: items}} when is_list(items) ->
        items

      {:ok, other} ->
        raise Error.new(:unknown_error, "Expected a page of items, got: #{inspect(other)}")

      {:error, %Error{} = error} ->
        raise error

      {:error, reason} ->
        raise Error.new(:unknown_error, "Listing failed: #{inspect(reason)}")
    end
  end

  defp validate!(name, value, min) do
    unless is_integer(value) and value >= min do
      raise ArgumentError, "#{inspect(name)} must be an integer >= #{min}, got: #{inspect(value)}"
    end
  end
end
