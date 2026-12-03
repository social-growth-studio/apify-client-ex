defmodule ApifyClient.Test.Stub do
  @moduledoc false

  # Helpers for tests that stub the Apify API with Req.Test. Each test module
  # stubs under its own name, so tests can run async.

  @doc "Options that route a call to the `name` stub, with a token and no retry delays."
  def opts(name, extra \\ []) do
    Keyword.merge(
      [
        token: "test-token",
        min_delay_between_retries_ms: 0,
        req_options: [plug: {Req.Test, name}]
      ],
      extra
    )
  end

  @doc "Sends `body` as a JSON response."
  def json(conn, status, body) do
    conn
    |> Plug.Conn.put_resp_content_type("application/json")
    |> Plug.Conn.send_resp(status, JSON.encode!(body))
  end

  @doc "Sends `body` with the given content type."
  def send(conn, status, content_type, body) do
    conn
    |> Plug.Conn.put_resp_content_type(content_type, nil)
    |> Plug.Conn.send_resp(status, body)
  end

  @doc "Reads the request body."
  def read_body(conn) do
    {:ok, body, _conn} = Plug.Conn.read_body(conn)
    body
  end

  @doc "First value of a request header."
  def header(conn, name), do: conn |> Plug.Conn.get_req_header(name) |> List.first()

  @doc "Decoded query params."
  def query(conn), do: URI.decode_query(conn.query_string)
end
