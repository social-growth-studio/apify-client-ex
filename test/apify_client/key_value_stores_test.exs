defmodule ApifyClient.KeyValueStoresTest do
  use ExUnit.Case, async: true

  import ApifyClient.Test.Stub, only: [json: 3, read_body: 1, header: 2]

  alias ApifyClient.Error
  alias ApifyClient.KeyValueStores
  alias ApifyClient.Schemas.ListOfKeys
  alias ApifyClient.Test.Stub

  defp opts(extra \\ []), do: Stub.opts(__MODULE__, extra)

  defp not_found(conn),
    do: json(conn, 404, %{"error" => %{"type" => "record-not-found", "message" => "x"}})

  describe "get_record/3" do
    test "decodes JSON records and returns others raw" do
      Req.Test.stub(__MODULE__, &json(&1, 200, %{"page" => 2}))
      assert {:ok, %{"page" => 2}} = KeyValueStores.get_record("store-1", "state", opts())

      Req.Test.stub(__MODULE__, &Stub.send(&1, 200, "image/png", <<137, 80>>))
      assert {:ok, <<137, 80>>} = KeyValueStores.get_record("store-1", "shot", opts())
    end

    test "returns not found for missing records" do
      Req.Test.stub(__MODULE__, &not_found/1)

      assert {:error, %Error{type: :not_found_error}} =
               KeyValueStores.get_record("store-1", "nope", opts())
    end
  end

  test "record_exists?/3" do
    Req.Test.stub(__MODULE__, &Plug.Conn.send_resp(&1, 200, ""))
    assert {:ok, true} = KeyValueStores.record_exists?("store-1", "state", opts())

    Req.Test.stub(__MODULE__, &Plug.Conn.send_resp(&1, 404, ""))
    assert {:ok, false} = KeyValueStores.record_exists?("store-1", "nope", opts())
  end

  describe "put_record/4" do
    setup do
      test_pid = self()

      Req.Test.stub(__MODULE__, fn conn ->
        send(
          test_pid,
          {:put, conn.method, conn.request_path, header(conn, "content-type"), read_body(conn)}
        )

        json(conn, 201, %{})
      end)

      :ok
    end

    test "stores maps as JSON" do
      assert :ok = KeyValueStores.put_record("store-1", "my key/1", %{"data" => 1}, opts())

      assert_received {:put, "PUT", "/v2/key-value-stores/store-1/records/my%20key%2F1",
                       "application/json", ~s({"data":1})}
    end

    test "stores binaries with a content type" do
      assert :ok =
               KeyValueStores.put_record(
                 "store-1",
                 "shot",
                 <<1, 2>>,
                 opts(content_type: "image/png")
               )

      assert_received {:put, "PUT", _path, "image/png", <<1, 2>>}
    end
  end

  test "delete_record/3" do
    Req.Test.stub(__MODULE__, &Plug.Conn.send_resp(&1, 204, ""))
    assert :ok = KeyValueStores.delete_record("store-1", "state", opts())
  end

  test "list_keys/2" do
    Req.Test.stub(__MODULE__, fn conn ->
      assert URI.decode_query(conn.query_string) == %{"exclusiveStartKey" => "a", "limit" => "2"}

      json(conn, 200, %{
        "data" => %{
          "items" => [%{"key" => "b", "size" => 1}],
          "isTruncated" => false,
          "nextExclusiveStartKey" => nil
        }
      })
    end)

    assert {:ok, %ListOfKeys{is_truncated: false, items: [%{key: "b"}]}} =
             KeyValueStores.list_keys("store-1", opts(exclusive_start_key: "a", limit: 2))
  end

  describe "stream_keys/2" do
    # Serves keys "k0".."k{total-1}" paged by exclusiveStartKey.
    defp stub_keys(total) do
      test_pid = self()
      keys = for i <- 0..(total - 1)//1, do: "k#{i}"

      Req.Test.stub(__MODULE__, fn conn ->
        query = URI.decode_query(conn.query_string)
        send(test_pid, {:page, query})
        limit = String.to_integer(query["limit"])

        rest =
          if start = query["exclusiveStartKey"],
            do: Enum.drop_while(keys, &(&1 != start)) |> tl(),
            else: keys

        {page, more} = Enum.split(rest, limit)

        json(conn, 200, %{
          "data" => %{
            "items" => Enum.map(page, &%{"key" => &1, "size" => 1}),
            "count" => length(page),
            "limit" => limit,
            "isTruncated" => more != [],
            "exclusiveStartKey" => query["exclusiveStartKey"],
            "nextExclusiveStartKey" => if(more != [], do: List.last(page))
          }
        })
      end)
    end

    defp pages do
      receive do
        {:page, query} -> [{query["exclusiveStartKey"], query["limit"]} | pages()]
      after
        0 -> []
      end
    end

    test "streams all keys page by page" do
      stub_keys(5)

      assert KeyValueStores.stream_keys("store-1", opts(page_size: 2)) |> Enum.map(& &1.key) ==
               ~w(k0 k1 k2 k3 k4)

      assert pages() == [{nil, "2"}, {"k1", "2"}, {"k3", "2"}]
    end

    test "applies :limit and :exclusive_start_key, passes :prefix on" do
      stub_keys(10)

      keys =
        KeyValueStores.stream_keys(
          "store-1",
          opts(exclusive_start_key: "k2", limit: 3, page_size: 2, prefix: "k")
        )
        |> Enum.map(& &1.key)

      assert keys == ~w(k3 k4 k5)
      assert_received {:page, %{"prefix" => "k"}}
      assert pages() == [{"k4", "1"}]
    end

    test "rejects invalid options and stops at limit 0" do
      assert_raise ArgumentError, fn -> KeyValueStores.stream_keys("store-1", page_size: 0) end
      assert_raise ArgumentError, fn -> KeyValueStores.stream_keys("store-1", limit: -1) end
      assert KeyValueStores.stream_keys("store-1", opts(limit: 0)) |> Enum.to_list() == []
    end

    test "is lazy and raises errors" do
      stub_keys(10)

      assert [%{key: "k0"}] =
               KeyValueStores.stream_keys("store-1", opts(page_size: 2)) |> Enum.take(1)

      assert pages() == [{nil, "2"}]

      Req.Test.stub(__MODULE__, &not_found/1)
      assert_raise Error, fn -> KeyValueStores.stream_keys("nope", opts()) |> Enum.to_list() end
    end
  end
end
