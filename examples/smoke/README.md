# Smoke tests against the real Apify API

Executable scripts that check the client against your Apify account. Each one
prints a ✓ per check, cleans up everything it created, and exits non-zero if a
check or a cleanup failed.

```sh
export APIFY_TOKEN="your-token"
mix run examples/smoke/datasets.exs
```

(or pass the token as the first argument: `mix run examples/smoke/datasets.exs your-token`)

| Script | Covers | Creates (and deletes) | Cost |
| --- | --- | --- | --- |
| `datasets.exs` | `ApifyClient.Datasets`: push, list (offset/limit/fields/desc, CSV, JSONL), stream | a dataset | free |
| `key_value_stores.exs` | `ApifyClient.KeyValueStores`: JSON/text/binary records, special keys, exists, list/stream keys, delete | a key-value store | free |
| `pagination.exs` | `ApifyClient.Pagination` over the Store, your runs and datasets | nothing (read-only) | free |
| `generated_api_request_queues.exs` | a part of the API without a wrapper: `ApifyClient.API.RequestQueues.*` with schema structs | a request queue | free |
| `actors_runs_logs.exs` | `ApifyClient.Actors`, `Runs`, `Logs`: call, start, abort, wait, get/stream logs | 2 runs of `apify/hello-world` | tiny compute |
| `tasks.exs` | `ApifyClient.Tasks`: get by name, call with saved input, start with override | a task, 2 runs of it | tiny compute |
| `builds.exs` | `ApifyClient.Builds`, `Actors.build/3`: get, wait, build, abort | a private Actor, 2 builds | ~1 min of build compute |
| `cleanup.exs` | finds leftovers (dry run by default; `--delete` deletes them) | nothing | free |

## No side effects

- Everything the scripts create is named `apify-client-smoke-…`. Its cleanup is
  registered as soon as it exists and runs at the end, also when a check fails.
- Runs are deleted together with their default dataset, key-value store and
  request queue. `apify/hello-world` is a free Actor and runs with 256 MB for a
  few seconds.
- If a script is killed before it can clean up (Ctrl-C twice), list what's left
  with `mix run examples/smoke/cleanup.exs` and delete it with `--delete`. It
  only touches resources whose name starts with `apify-client-smoke-`. Runs
  have no name, so a killed script's runs stay in the run history of
  `apify/hello-world` or the temporary task.
- Compute used by runs and builds is billed as usual, even though the runs and
  builds are deleted afterwards.
