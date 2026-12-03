# Finds resources the smoke scripts left behind (everything named
# `apify-client-smoke-*`) and optionally deletes them.
#
#     APIFY_TOKEN="your-token" mix run examples/smoke/cleanup.exs            # list only
#     APIFY_TOKEN="your-token" mix run examples/smoke/cleanup.exs --delete   # delete them
#
# Only touches resources whose name starts with `apify-client-smoke-`.
# Doubles as an example of ApifyClient.Pagination over several list endpoints.

Code.require_file("support.exs", __DIR__)

alias ApifyClient.API
alias ApifyClient.Pagination

delete? = "--delete" in System.argv()

Smoke.run(
  __ENV__.file,
  "Smoke test leftovers#{if delete?, do: " (deleting)", else: " (dry run)"}",
  fn config ->
    kinds = [
      {"Actor", &API.Actors.list/1, [my: true], &API.Actors.delete/2},
      {"task", &API.Tasks.list/1, [], &API.Tasks.delete/2},
      {"dataset", &API.Datasets.list/1, [], &API.Datasets.delete/2},
      {"key-value store", &API.KeyValueStores.list/1, [], &API.KeyValueStores.delete/2},
      {"request queue", &API.RequestQueues.list/1, [], &API.RequestQueues.delete/2}
    ]

    leftovers =
      for {kind, list, list_opts, delete} <- kinds,
          item <- Pagination.stream(list, [config: config] ++ list_opts),
          is_binary(item.name) and String.starts_with?(item.name, Smoke.prefix()) do
        {kind, item, delete}
      end

    Smoke.step("Found #{length(leftovers)} leftover(s)")

    for {kind, item, delete} <- leftovers do
      if delete? do
        Smoke.ok!(delete.(item.id, config: config), "delete #{kind} #{item.name}")
        Smoke.check(true, "deleted #{kind} #{item.name} (#{item.id})")
      else
        Smoke.info("#{kind} #{item.name} (#{item.id})")
      end
    end

    if leftovers != [] and not delete? do
      Smoke.info("Run again with --delete to delete them.")
    end
  end,
  "Done."
)
