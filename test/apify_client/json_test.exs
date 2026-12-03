defmodule ApifyClient.JSONTest do
  use ExUnit.Case, async: false

  alias ApifyClient.{Config, Error, HTTPClient}
  alias ApifyClient.Resources.{Actor, RequestQueue}

  defmodule TrackingAdapter do
    @moduledoc false
    @behaviour ApifyClient.JSON

    alias ApifyClient.JSON.Native

    @impl ApifyClient.JSON
    def encode_to_iodata!(term) do
      send(self(), {:json_encode, term})
      Native.encode_to_iodata!(term)
    end

    @impl ApifyClient.JSON
    def decode(binary) do
      send(self(), {:json_decode, binary})
      Native.decode(binary)
    end
  end

  setup do
    original_req_options = Application.get_env(:apify_client, :req_options)
    Application.put_env(:apify_client, :req_options, plug: {Req.Test, __MODULE__})

    on_exit(fn -> Application.put_env(:apify_client, :req_options, original_req_options) end)
  end

  describe "adapters" do
    for adapter <- [ApifyClient.JSON.Native, ApifyClient.JSON.Jason] do
      test "#{inspect(adapter)} round-trips terms" do
        adapter = unquote(adapter)
        json = ApifyClient.JSON.encode!(adapter, %{"a" => [1, "two", nil, true]})

        assert is_binary(json)
        assert {:ok, %{"a" => [1, "two", nil, true]}} = adapter.decode(json)
      end

      test "#{inspect(adapter)} returns an exception for invalid JSON" do
        assert {:error, %{__exception__: true}} = unquote(adapter).decode("{not json")
      end
    end
  end

  describe "adapter selection" do
    test "defaults to the native adapter" do
      assert Config.new().json_library == ApifyClient.JSON.Native
    end

    test "reads the application environment" do
      Application.put_env(:apify_client, :json_library, TrackingAdapter)
      on_exit(fn -> Application.delete_env(:apify_client, :json_library) end)

      assert Config.new().json_library == TrackingAdapter
    end

    test "can be set per client" do
      client = ApifyClient.new(token: "token", json_library: TrackingAdapter)

      assert client.config.json_library == TrackingAdapter
    end
  end

  describe "HTTPClient" do
    test "encodes request bodies and decodes responses with the configured adapter" do
      Req.Test.stub(__MODULE__, fn conn ->
        assert Plug.Conn.get_req_header(conn, "content-type") == ["application/json"]
        {:ok, body, conn} = Plug.Conn.read_body(conn)
        assert JSON.decode!(body) == %{"url" => "https://example.com"}

        conn
        |> Plug.Conn.put_resp_content_type("application/json")
        |> Plug.Conn.resp(201, ~s({"data":{"id":"abc"}}))
      end)

      http_client = http_client(json_library: TrackingAdapter)

      assert {:ok, %{"id" => "abc"}} =
               HTTPClient.post(http_client, "/things", %{url: "https://example.com"})

      assert_received {:json_encode, %{url: "https://example.com"}}
      assert_received {:json_decode, ~s({"data":{"id":"abc"}})}
    end

    test "accepts caller headers as a map" do
      Req.Test.stub(__MODULE__, fn conn ->
        assert Plug.Conn.get_req_header(conn, "content-type") == ["application/json"]
        assert Plug.Conn.get_req_header(conn, "x-custom") == ["1"]
        Plug.Conn.resp(conn, 204, "")
      end)

      assert {:ok, _} =
               HTTPClient.post(http_client([]), "/things", %{a: 1}, headers: %{"x-custom" => "1"})
    end

    test "keeps a content type set by the caller" do
      Req.Test.stub(__MODULE__, fn conn ->
        assert Plug.Conn.get_req_header(conn, "content-type") == [
                 "application/json; charset=utf-8"
               ]

        Plug.Conn.resp(conn, 204, "")
      end)

      assert {:ok, _} =
               HTTPClient.post(http_client([]), "/things", %{a: 1},
                 headers: [{"Content-Type", "application/json; charset=utf-8"}]
               )
    end

    test "passes non-JSON bodies through untouched" do
      Req.Test.stub(__MODULE__, fn conn ->
        assert Plug.Conn.get_req_header(conn, "content-type") == ["text/plain"]
        assert {:ok, "raw body", conn} = Plug.Conn.read_body(conn)
        Plug.Conn.resp(conn, 204, "")
      end)

      http_client = http_client(json_library: TrackingAdapter)

      assert {:ok, ""} =
               HTTPClient.put(http_client, "/records/key", "raw body", content_type: "text/plain")

      refute_received {:json_encode, _}
    end

    test "extracts the message from JSON error bodies served without a JSON content type" do
      Req.Test.stub(__MODULE__, fn conn ->
        conn
        |> Plug.Conn.put_resp_content_type("text/plain")
        |> Plug.Conn.resp(404, ~s({"error":{"message":"Actor was not found"}}))
      end)

      http_client = http_client(json_library: TrackingAdapter)

      assert {:error, %Error{type: :not_found_error, message: "Actor was not found"}} =
               HTTPClient.get(http_client, "/acts/missing")

      assert_received {:json_decode, _}
    end
  end

  describe "resources" do
    test "Actor.call encodes webhooks with the configured adapter" do
      Req.Test.stub(__MODULE__, fn conn ->
        conn = Plug.Conn.fetch_query_params(conn)
        webhooks = conn.query_params["webhooks"] |> Base.decode64!() |> JSON.decode!()
        assert webhooks == [%{"eventTypes" => ["ACTOR.RUN.SUCCEEDED"]}]

        conn
        |> Plug.Conn.put_resp_content_type("application/json")
        |> Plug.Conn.resp(201, ~s({"data":{"id":"run"}}))
      end)

      client = ApifyClient.new(token: "token", json_library: TrackingAdapter)
      webhooks = [%{"eventTypes" => ["ACTOR.RUN.SUCCEEDED"]}]

      assert {:ok, %{"id" => "run"}} =
               client
               |> Actor.new("apify~web-scraper")
               |> Actor.call(%{}, %{webhooks: webhooks})

      assert_received {:json_encode, ^webhooks}
    end

    test "RequestQueue.add_request encodes structured payloads with the configured adapter" do
      Req.Test.stub(__MODULE__, fn conn ->
        {:ok, body, conn} = Plug.Conn.read_body(conn)
        assert %{"payload" => payload} = JSON.decode!(body)
        assert JSON.decode!(payload) == %{"query" => "elixir"}

        conn
        |> Plug.Conn.put_resp_content_type("application/json")
        |> Plug.Conn.resp(201, ~s({"data":{"requestId":"req"}}))
      end)

      client = ApifyClient.new(token: "token", json_library: TrackingAdapter)

      assert {:ok, %{"requestId" => "req"}} =
               client
               |> RequestQueue.new("queue-id")
               |> RequestQueue.add_request(%{
                 url: "https://example.com",
                 payload: %{query: "elixir"}
               })

      assert_received {:json_encode, %{"query" => "elixir"}}
    end
  end

  defp http_client(opts) do
    [token: "token", max_retries: 0]
    |> Keyword.merge(opts)
    |> Config.new()
    |> HTTPClient.new()
  end
end
