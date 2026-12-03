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
end
