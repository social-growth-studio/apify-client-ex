# Smoke test for ApifyClient.Pagination against the real API.
#
#     APIFY_TOKEN="your-token" mix run examples/smoke/pagination.exs
#
# Read-only: lists Actors in the public Apify Store and your own runs and
# datasets. Creates nothing. Free.

Code.require_file("support.exs", __DIR__)

alias ApifyClient.API
alias ApifyClient.Pagination

Smoke.run(__ENV__.file, "ApifyClient.Pagination", fn config ->
  Smoke.step("Apify Store: pages of 5 vs one request for 12")
  one_request = Smoke.ok!(API.Store.list(config: config, category: "AI", limit: 12), "store list")

  streamed =
    Pagination.stream(&API.Store.list/1, config: config, category: "AI", page_size: 5, limit: 12)
    |> Enum.to_list()

  Smoke.check(length(streamed) == 12, "streamed 12 Actors in pages of 5")

  Smoke.check(
    Enum.map(streamed, & &1.id) == Enum.map(one_request.items, & &1.id),
    "same Actors in the same order as a single request"
  )

  Smoke.info("first: #{hd(streamed).username}/#{hd(streamed).name}")

  Smoke.step("An endpoint that ignores offset (the Store with search) raises instead of looping")

  raised =
    try do
      Pagination.stream(&API.Store.list/1, config: config, search: "scraper", page_size: 5)
      |> Enum.take(20)

      nil
    rescue
      error in ApifyClient.Error -> error
    end

  Smoke.check(match?(%ApifyClient.Error{}, raised), "raised: #{raised && raised.message}")

  Smoke.step("Laziness: Enum.take/2 only fetches what it needs")
  test_pid = self()

  counting_list = fn opts ->
    send(test_pid, :page_requested)
    API.Store.list(opts)
  end

  taken =
    Pagination.stream(counting_list, config: config, category: "AI", page_size: 3)
    |> Enum.take(4)

  requests =
    Stream.repeatedly(fn -> receive(do: (:page_requested -> 1), after: (0 -> nil)) end)
    |> Enum.take_while(& &1)
    |> length()

  Smoke.check(length(taken) == 4 and requests == 2, "4 items took 2 requests of 3")

  Smoke.step("Your runs, newest first (empty is fine)")

  runs =
    Pagination.stream(&API.Runs.list/1, config: config, desc: true, page_size: 10, limit: 25)
    |> Enum.to_list()

  Smoke.info("#{length(runs)} runs")
  Enum.take(runs, 3) |> Enum.each(&Smoke.info("#{&1.id} #{&1.status} #{&1.started_at}"))

  Smoke.check(
    Enum.all?(runs, &match?(%ApifyClient.Schemas.RunListItem{}, &1)),
    "items are RunListItem structs"
  )

  started = runs |> Enum.map(& &1.started_at) |> Enum.reject(&is_nil/1)

  Smoke.check(
    started == Enum.sort(started, {:desc, DateTime}),
    "desc: true is passed through (newest first)"
  )

  Smoke.step("Your datasets (empty is fine)")

  datasets =
    Pagination.stream(&API.Datasets.list/1, config: config, page_size: 50) |> Enum.to_list()

  Smoke.check(is_list(datasets), "#{length(datasets)} named datasets")
end)
