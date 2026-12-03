defmodule ApifyClient.PaginationTest do
  use ExUnit.Case, async: true

  import ApifyClient.Test.Stub, only: [json: 3, query: 1]

  alias ApifyClient.API.Actors.Runs, as: ActorRuns
  alias ApifyClient.Error
  alias ApifyClient.Pagination
  alias ApifyClient.Schemas.RunListItem
  alias ApifyClient.Test.Stub

  defp opts(extra \\ []), do: Stub.opts(__MODULE__, extra)

  # Serves `total` runs as ListOfRuns pages, reporting the offset/limit asked for.
  defp stub_runs(total) do
    test_pid = self()

    Req.Test.stub(__MODULE__, fn conn ->
      query = query(conn)
      send(test_pid, {:page, query})
      offset = String.to_integer(query["offset"])
      limit = String.to_integer(query["limit"])
      items = for i <- offset..(min(offset + limit, total) - 1)//1, do: %{"id" => "run-#{i}"}

      json(conn, 200, %{
        "data" => %{
          "total" => total,
          "offset" => offset,
          "limit" => limit,
          "count" => length(items),
          "items" => items
        }
      })
    end)
  end

  defp pages do
    receive do
      {:page, query} -> [{query["offset"], query["limit"]} | pages()]
    after
      0 -> []
    end
  end

  defp list_runs(opts), do: ActorRuns.list("actor-1", opts)

  test "streams the items of all pages" do
    stub_runs(5)

    assert [%RunListItem{id: "run-0"} | _] =
             runs = Pagination.stream(&list_runs/1, opts(page_size: 2)) |> Enum.to_list()

    assert Enum.map(runs, & &1.id) == ~w(run-0 run-1 run-2 run-3 run-4)
    assert pages() == [{"0", "2"}, {"2", "2"}, {"4", "2"}]
  end

  test "stops after a short page, ignoring total (the Store reports the page size there)" do
    stub_runs(4)

    assert Pagination.stream(&list_runs/1, opts(page_size: 2)) |> Enum.count() == 4
    assert pages() == [{"0", "2"}, {"2", "2"}, {"4", "2"}]

    pages = %{
      0 => %{items: [1, 2], total: 2},
      2 => %{items: [3, 4], total: 2},
      4 => %{items: [5], total: 1}
    }

    list = fn opts -> {:ok, Map.fetch!(pages, opts[:offset])} end
    assert Pagination.stream(list, page_size: 2) |> Enum.to_list() == [1, 2, 3, 4, 5]
  end

  test "applies :offset and :limit to the whole stream and passes other options on" do
    stub_runs(10)

    ids =
      Pagination.stream(&list_runs/1, opts(offset: 1, limit: 4, page_size: 3, desc: true))
      |> Enum.map(& &1.id)

    assert ids == ~w(run-1 run-2 run-3 run-4)
    assert_received {:page, %{"desc" => "true"}}
    assert pages() == [{"4", "1"}]
  end

  test "is lazy" do
    stub_runs(10)

    assert [%RunListItem{id: "run-0"}] =
             Pagination.stream(&list_runs/1, opts(page_size: 2)) |> Enum.take(1)

    assert pages() == [{"0", "2"}]
  end

  test "accepts list functions returning plain lists" do
    pages = %{0 => [1, 2], 2 => [3]}
    list = fn opts -> {:ok, Map.fetch!(pages, opts[:offset])} end

    assert Pagination.stream(list, page_size: 2) |> Enum.to_list() == [1, 2, 3]
  end

  test "raises when the endpoint ignores the offset" do
    # Like the Store with `search`: always the first page, reporting offset 0.
    list = fn opts ->
      {:ok, %{offset: 0, total: opts[:limit], items: Enum.to_list(1..opts[:limit])}}
    end

    assert_raise Error, ~r/ignored offset=2/, fn ->
      Pagination.stream(list, page_size: 2) |> Enum.to_list()
    end
  end

  test "raises errors" do
    Req.Test.stub(
      __MODULE__,
      &json(&1, 404, %{"error" => %{"type" => "record-not-found", "message" => "x"}})
    )

    assert_raise Error, ~r/not_found_error/, fn ->
      Pagination.stream(&list_runs/1, opts()) |> Enum.to_list()
    end

    assert_raise Error, ~r/:boom/, fn ->
      Pagination.stream(fn _ -> {:error, :boom} end) |> Enum.to_list()
    end
  end

  test "rejects invalid options" do
    assert_raise ArgumentError, fn -> Pagination.stream(&list_runs/1, page_size: 0) end
    assert_raise ArgumentError, fn -> Pagination.stream(&list_runs/1, limit: -1) end
    assert_raise ArgumentError, fn -> Pagination.stream(&list_runs/1, offset: "1") end
  end
end
