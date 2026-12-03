# Smoke test for ApifyClient.KeyValueStores against the real API.
#
#     APIFY_TOKEN="your-token" mix run examples/smoke/key_value_stores.exs
#
# Creates one temporary key-value store and deletes it at the end. Free.

Code.require_file("support.exs", __DIR__)

alias ApifyClient.API
alias ApifyClient.KeyValueStores

Smoke.run(__ENV__.file, "ApifyClient.KeyValueStores", fn config ->
  Smoke.step("Create a temporary key-value store (generated API)")

  store =
    Smoke.ok!(
      API.KeyValueStores.create(config: config, name: Smoke.unique_name("store")),
      "create store"
    )

  Smoke.defer("delete store #{store.name}", fn ->
    API.KeyValueStores.delete(store.id, config: config)
  end)

  Smoke.check(is_binary(store.id), "created #{store.name} (#{store.id})")

  Smoke.step("put_record/4 and get_record/3")
  state = %{"page" => 2, "data" => [1, 2, 3], "nested" => %{"ok" => true}}

  Smoke.check(
    KeyValueStores.put_record(store.id, "state", state, config: config) == :ok,
    "stored a map as JSON"
  )

  Smoke.check(
    KeyValueStores.get_record(store.id, "state", config: config) == {:ok, state},
    "read it back unchanged (a \"data\" key is not unwrapped)"
  )

  Smoke.check(
    KeyValueStores.put_record(store.id, "list", [1, "two", nil], config: config) == :ok,
    "stored a list as JSON"
  )

  Smoke.check(
    KeyValueStores.get_record(store.id, "list", config: config) == {:ok, [1, "two", nil]},
    "read the list back"
  )

  Smoke.check(
    KeyValueStores.put_record(store.id, "note.txt", "héllo wörld", config: config) == :ok,
    "stored a UTF-8 binary (text/plain)"
  )

  Smoke.check(
    KeyValueStores.get_record(store.id, "note.txt", config: config) == {:ok, "héllo wörld"},
    "read the text back"
  )

  png = <<137, 80, 78, 71, 13, 10, 26, 10, 0, 255, 1, 2>>

  Smoke.check(
    KeyValueStores.put_record(store.id, "image.png", png,
      config: config,
      content_type: "image/png"
    ) == :ok,
    "stored binary data with content_type: \"image/png\""
  )

  Smoke.check(
    KeyValueStores.get_record(store.id, "image.png", config: config) == {:ok, png},
    "read the bytes back unchanged"
  )

  # Keys may contain a-zA-Z0-9!-_.'() ; the special ones must be URL-encoded.
  odd_key = "odd.key_(1)!'x"

  Smoke.check(
    KeyValueStores.put_record(store.id, odd_key, %{"k" => 1}, config: config) == :ok,
    "stored a key with ( ) ! ' characters"
  )

  Smoke.check(
    KeyValueStores.get_record(store.id, odd_key, config: config) == {:ok, %{"k" => 1}},
    "read it back (key is URL-encoded)"
  )

  Smoke.step("record_exists?/3")

  Smoke.check(
    KeyValueStores.record_exists?(store.id, "state", config: config) == {:ok, true},
    "existing record"
  )

  Smoke.check(
    KeyValueStores.record_exists?(store.id, "missing", config: config) == {:ok, false},
    "missing record"
  )

  Smoke.step("list_keys/2 and stream_keys/2")

  for i <- 1..5,
      do:
        Smoke.ok!(
          KeyValueStores.put_record(store.id, "item-#{i}", %{"i" => i}, config: config),
          "put item-#{i}"
        )

  page = Smoke.ok!(KeyValueStores.list_keys(store.id, config: config, limit: 3), "list keys")

  Smoke.check(
    length(page.items) == 3 and page.is_truncated,
    "list_keys(limit: 3) returns a truncated page of 3"
  )

  Smoke.info("next_exclusive_start_key: #{page.next_exclusive_start_key}")

  all_keys =
    store.id |> KeyValueStores.stream_keys(config: config, page_size: 2) |> Enum.map(& &1.key)

  expected =
    Enum.sort(["state", "list", "note.txt", "image.png", odd_key | Enum.map(1..5, &"item-#{&1}")])

  Smoke.check(
    Enum.sort(all_keys) == expected,
    "stream_keys over pages of 2 returns all #{length(expected)} keys"
  )

  items =
    store.id
    |> KeyValueStores.stream_keys(config: config, prefix: "item-", page_size: 2)
    |> Enum.map(& &1.key)

  Smoke.check(
    items == Enum.map(1..5, &"item-#{&1}"),
    "prefix: \"item-\" returns only item-1..item-5"
  )

  limited =
    store.id
    |> KeyValueStores.stream_keys(
      config: config,
      prefix: "item-",
      exclusive_start_key: "item-1",
      limit: 2
    )
    |> Enum.map(& &1.key)

  Smoke.check(
    limited == ["item-2", "item-3"],
    "exclusive_start_key: \"item-1\", limit: 2 returns item-2, item-3"
  )

  Smoke.step("delete_record/3")

  Smoke.check(
    KeyValueStores.delete_record(store.id, "state", config: config) == :ok,
    "deleted a record"
  )

  Smoke.check(
    match?(
      {:error, %ApifyClient.Error{type: :not_found_error}},
      KeyValueStores.get_record(store.id, "state", config: config)
    ),
    "reading it now is {:error, %ApifyClient.Error{type: :not_found_error}}"
  )
end)
