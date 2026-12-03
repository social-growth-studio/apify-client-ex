# Smoke test for ApifyClient.Datasets against the real API.
#
#     APIFY_TOKEN="your-token" mix run examples/smoke/datasets.exs
#
# Creates one temporary dataset and deletes it at the end. Free.

Code.require_file("support.exs", __DIR__)

alias ApifyClient.API
alias ApifyClient.Datasets

Smoke.run(__ENV__.file, "ApifyClient.Datasets", fn config ->
  Smoke.step("Create a temporary dataset (generated API)")

  dataset =
    Smoke.ok!(
      API.Datasets.create(config: config, name: Smoke.unique_name("dataset")),
      "create dataset"
    )

  Smoke.defer("delete dataset #{dataset.name}", fn ->
    API.Datasets.delete(dataset.id, config: config)
  end)

  Smoke.check(is_binary(dataset.id), "created #{dataset.name} (#{dataset.id})")

  Smoke.step("push_items/3")

  items =
    for i <- 1..25,
        do: %{"index" => i, "title" => "Item #{i}", "tags" => ["smoke", "n#{rem(i, 3)}"]}

  Smoke.check(
    Datasets.push_items(dataset.id, items, config: config) == :ok,
    "pushed 25 items as a list"
  )

  Smoke.check(
    Datasets.push_items(dataset.id, %{"index" => 26, "title" => "Single"}, config: config) == :ok,
    "pushed one item as a map"
  )

  # Pushed items can take a moment to become readable.
  Process.sleep(2000)

  Smoke.step("list_items/2")
  all = Smoke.ok!(Datasets.list_items(dataset.id, config: config), "list items")
  Smoke.check(length(all) == 26, "26 items")

  Smoke.check(
    Enum.map(all, & &1["index"]) == Enum.to_list(1..26),
    "in the order they were pushed"
  )

  page =
    Smoke.ok!(
      Datasets.list_items(dataset.id, config: config, offset: 10, limit: 5),
      "list a page"
    )

  Smoke.check(
    Enum.map(page, & &1["index"]) == [11, 12, 13, 14, 15],
    "offset: 10, limit: 5 returns items 11..15"
  )

  fields =
    Smoke.ok!(
      Datasets.list_items(dataset.id, config: config, fields: ["index"], limit: 2),
      "list fields"
    )

  Smoke.check(
    fields == [%{"index" => 1}, %{"index" => 2}],
    "fields: [\"index\"] keeps only that field"
  )

  desc =
    Smoke.ok!(Datasets.list_items(dataset.id, config: config, desc: true, limit: 1), "list desc")

  Smoke.check(
    desc == [%{"index" => 26, "title" => "Single"}],
    "desc: true returns the newest item first"
  )

  Smoke.step("list_items/2 in other formats (raw binaries)")

  csv =
    Smoke.ok!(
      Datasets.list_items(dataset.id,
        config: config,
        format: "csv",
        fields: ["index", "title"],
        limit: 2
      ),
      "csv"
    )

  Smoke.info(inspect(csv))

  Smoke.check(
    is_binary(csv) and csv =~ "index" and csv =~ "Item 1",
    "format: \"csv\" returns CSV text"
  )

  jsonl =
    Smoke.ok!(Datasets.list_items(dataset.id, config: config, format: "jsonl", limit: 3), "jsonl")

  Smoke.check(
    jsonl |> String.split("\n", trim: true) |> length() == 3,
    "format: \"jsonl\" returns 3 lines"
  )

  Smoke.step("stream_items/2")
  streamed = dataset.id |> Datasets.stream_items(config: config, page_size: 7) |> Enum.to_list()
  Smoke.check(streamed == all, "pages of 7 return the same 26 items")

  window =
    dataset.id
    |> Datasets.stream_items(config: config, page_size: 4, offset: 5, limit: 9)
    |> Enum.map(& &1["index"])

  Smoke.check(
    window == Enum.to_list(6..14),
    "offset: 5, limit: 9 over pages of 4 returns items 6..14"
  )

  first = dataset.id |> Datasets.stream_items(config: config, page_size: 3) |> Enum.take(2)
  Smoke.check(Enum.map(first, & &1["index"]) == [1, 2], "Enum.take/2 stops early")

  Smoke.step("Errors")

  Smoke.check(
    match?(
      {:error, %ApifyClient.Error{type: :not_found_error}},
      Datasets.list_items("does-not-exist-#{System.unique_integer([:positive])}", config: config)
    ),
    "a missing dataset is {:error, %ApifyClient.Error{type: :not_found_error}}"
  )
end)
