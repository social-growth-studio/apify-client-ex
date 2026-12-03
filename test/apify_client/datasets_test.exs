defmodule ApifyClient.DatasetsTest do
  use ExUnit.Case, async: true

  import ApifyClient.Test.Stub, only: [json: 3, read_body: 1, query: 1]

  alias ApifyClient.Datasets
  alias ApifyClient.Error
  alias ApifyClient.Test.Stub

  defp opts(extra \\ []), do: Stub.opts(__MODULE__, extra)

  # Serves `total` items ("id" 0..total-1) with offset/limit paging.
  defp stub_items(total) do
    test_pid = self()

    Req.Test.stub(__MODULE__, fn conn ->
      query = query(conn)
      send(test_pid, {:page, query})
      offset = String.to_integer(query["offset"])
      limit = String.to_integer(query["limit"])
      items = for id <- offset..(min(offset + limit, total) - 1)//1, do: %{"id" => id}
      json(conn, 200, items)
    end)
  end

  defp pages do
    receive do
      {:page, query} -> [{query["offset"], query["limit"]} | pages()]
    after
      0 -> []
    end
  end

  test "list_items/2 returns one page" do
    stub_items(5)

    assert {:ok, [%{"id" => 2}, %{"id" => 3}]} =
             Datasets.list_items("dataset-1", opts(offset: 2, limit: 2))
  end

  describe "stream_items/2" do
    test "fetches pages lazily until a short page" do
      stub_items(5)

      assert Datasets.stream_items("dataset-1", opts(page_size: 2)) |> Enum.map(& &1["id"]) == [
               0,
               1,
               2,
               3,
               4
             ]

      assert pages() == [{"0", "2"}, {"2", "2"}, {"4", "2"}]
    end

    test "stops after an empty page when the total is a multiple of the page size" do
      stub_items(4)

      assert Datasets.stream_items("dataset-1", opts(page_size: 2)) |> Enum.count() == 4
      assert pages() == [{"0", "2"}, {"2", "2"}, {"4", "2"}]
    end

    test "applies :offset and :limit to the whole stream" do
      stub_items(10)

      assert Datasets.stream_items("dataset-1", opts(page_size: 3, offset: 1, limit: 4))
             |> Enum.map(& &1["id"]) ==
               [1, 2, 3, 4]

      assert pages() == [{"1", "3"}, {"4", "1"}]
    end

    test "only fetches what is consumed" do
      stub_items(10)

      assert Datasets.stream_items("dataset-1", opts(page_size: 2)) |> Enum.take(1) == [
               %{"id" => 0}
             ]

      assert pages() == [{"0", "2"}]
    end

    test "passes other options and always asks for JSON" do
      stub_items(1)

      Datasets.stream_items("dataset-1", opts(clean: true, fields: ["id"], format: "csv"))
      |> Enum.to_list()

      assert_received {:page, %{"clean" => "true", "fields" => "id"} = query}
      refute Map.has_key?(query, "format")
    end

    test "rejects invalid paging options" do
      assert_raise ArgumentError, fn -> Datasets.stream_items("dataset-1", opts(page_size: 0)) end
      assert_raise ArgumentError, fn -> Datasets.stream_items("dataset-1", opts(limit: -1)) end
    end

    test "raises errors" do
      Req.Test.stub(
        __MODULE__,
        &json(&1, 404, %{"error" => %{"type" => "record-not-found", "message" => "x"}})
      )

      assert_raise Error, ~r/not_found_error/, fn ->
        Datasets.stream_items("missing", opts()) |> Enum.to_list()
      end
    end
  end

  test "push_items/3 posts the items" do
    test_pid = self()

    Req.Test.stub(__MODULE__, fn conn ->
      send(test_pid, {:body, conn.method, read_body(conn)})
      Plug.Conn.send_resp(conn, 201, "")
    end)

    assert :ok = Datasets.push_items("dataset-1", [%{"a" => 1}], opts())
    assert_received {:body, "POST", ~s([{"a":1}])}
  end
end
