defmodule ApifyClient.JSONTest do
  use ExUnit.Case, async: false

  import ApifyClient.Test.Stub, only: [json: 3, read_body: 1, query: 1]

  alias ApifyClient.Actors
  alias ApifyClient.API
  alias ApifyClient.Config
  alias ApifyClient.Error
  alias ApifyClient.Schemas
  alias ApifyClient.Test.Stub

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

  defp opts(extra),
    do: Stub.opts(__MODULE__, [json_library: TrackingAdapter] ++ extra)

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

    test "can be set per call" do
      assert Config.new(json_library: TrackingAdapter).json_library == TrackingAdapter
    end
  end

  describe "client" do
    test "encodes request bodies and decodes responses with the configured adapter" do
      Req.Test.stub(__MODULE__, fn conn ->
        assert JSON.decode!(read_body(conn)) == %{"generalAccess" => "RESTRICTED"}
        json(conn, 200, %{"data" => %{"id" => "dataset-1"}})
      end)

      body = %Schemas.UpdateDatasetRequest{general_access: "RESTRICTED"}

      assert {:ok, %Schemas.DatasetResource{id: "dataset-1"}} =
               API.Datasets.update("dataset-1", body, opts([]))

      assert_received {:json_encode, %{"generalAccess" => "RESTRICTED"}}
      assert_received {:json_decode, _json}
    end

    test "decodes JSON error bodies served without a JSON content type" do
      Req.Test.stub(__MODULE__, fn conn ->
        conn
        |> Plug.Conn.put_resp_content_type("text/plain")
        |> Plug.Conn.send_resp(
          404,
          ~s({"error":{"type":"record-not-found","message":"Actor was not found"}})
        )
      end)

      assert {:error, %Error{type: :not_found_error, message: "Actor was not found"}} =
               Actors.get("missing", opts([]))

      assert_received {:json_decode, _json}
    end

    test "Actors.start encodes webhooks with the configured adapter" do
      webhooks = [%{"eventTypes" => ["ACTOR.RUN.SUCCEEDED"]}]

      Req.Test.stub(__MODULE__, fn conn ->
        assert conn |> query() |> Map.fetch!("webhooks") |> Base.decode64!() |> JSON.decode!() ==
                 webhooks

        json(conn, 201, %{"data" => %{"id" => "run"}})
      end)

      assert {:ok, %Schemas.Run{id: "run"}} =
               Actors.start("apify/web-scraper", %{}, opts(webhooks: webhooks))

      assert_received {:json_encode, ^webhooks}
    end
  end
end
