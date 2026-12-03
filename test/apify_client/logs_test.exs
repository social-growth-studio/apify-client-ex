defmodule ApifyClient.LogsTest do
  use ExUnit.Case, async: true

  import ApifyClient.Test.Stub, only: [json: 3, query: 1]

  alias ApifyClient.Error
  alias ApifyClient.Logs
  alias ApifyClient.Test.Stub

  defp opts(extra \\ []), do: Stub.opts(__MODULE__, extra)

  test "get/2 returns the log text" do
    test_pid = self()

    Req.Test.stub(__MODULE__, fn conn ->
      send(test_pid, {:request, conn.request_path, query(conn)})
      Stub.send(conn, 200, "text/plain", "line 1\nline 2\n")
    end)

    assert {:ok, "line 1\nline 2\n"} = Logs.get("run-1", opts(raw: true))
    assert_received {:request, "/v2/logs/run-1", %{"raw" => "true"}}
  end

  test "get/2 returns an empty string for an empty log" do
    Req.Test.stub(__MODULE__, &Stub.send(&1, 200, "text/plain", ""))
    assert {:ok, ""} = Logs.get("run-1", opts())
  end

  test "stream/2 streams the log" do
    test_pid = self()

    Req.Test.stub(__MODULE__, fn conn ->
      send(test_pid, {:query, query(conn)})
      conn = Plug.Conn.send_chunked(conn, 200)
      {:ok, conn} = Plug.Conn.chunk(conn, "line 1\n")
      {:ok, conn} = Plug.Conn.chunk(conn, "line 2\n")
      conn
    end)

    assert {:ok, stream} = Logs.stream("run-1", opts())
    assert Enum.join(stream) == "line 1\nline 2\n"
    assert_received {:query, %{"stream" => "true"}}
  end

  test "stream/2 returns errors before streaming" do
    Req.Test.stub(
      __MODULE__,
      &json(&1, 404, %{"error" => %{"type" => "record-not-found", "message" => "No log"}})
    )

    assert {:error,
            %Error{
              type: :not_found_error,
              message: "No log",
              details: %{error_type: "record-not-found"}
            }} =
             Logs.stream("missing", opts())
  end
end
