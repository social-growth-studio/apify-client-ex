# Smoke test for ApifyClient.Actors, ApifyClient.Runs and ApifyClient.Logs
# against the real API.
#
#     APIFY_TOKEN="your-token" mix run examples/smoke/actors_runs_logs.exs
#
# Runs the free `apify/hello-world` Actor twice (256 MB, a few seconds each),
# then deletes both runs and their default storages. Uses a tiny amount of
# platform compute.

Code.require_file("support.exs", __DIR__)

alias ApifyClient.{Actors, KeyValueStores, Logs, Runs}

actor = "apify/hello-world"

Smoke.run(__ENV__.file, "ApifyClient.Actors / Runs / Logs", fn config ->
  message = "Hello from apify_client smoke test #{System.unique_integer([:positive])}"

  Smoke.step("Actors.get/2")
  info = Smoke.ok!(Actors.get(actor, config: config), "get actor")

  Smoke.check(
    info.name == "hello-world" and info.username == "apify",
    "found #{info.username}/#{info.name} (\"/\" sent as \"~\")"
  )

  Smoke.step("Actors.call/3 (start and wait)")

  run =
    Smoke.ok!(
      Actors.call(actor, %{"message" => message}, config: config, memory: 256, wait_secs: 300),
      "call"
    )

  Smoke.defer("delete run #{run.id}", fn -> Smoke.delete_run(run.id, config) end)

  Smoke.info(
    "run #{run.id}: #{run.status}, started #{run.started_at}, finished #{run.finished_at}"
  )

  Smoke.check(Runs.finished?(run) and Runs.succeeded?(run), "run SUCCEEDED")
  Smoke.check(match?(%DateTime{}, run.started_at), "started_at is a DateTime")
  Smoke.check(run.options.memory_mbytes == 256, "memory: 256 was applied")

  Smoke.step("Runs.get/2")
  fetched = Smoke.ok!(Runs.get(run.id, config: config), "get run")
  Smoke.check(fetched.id == run.id and fetched.status == "SUCCEEDED", "fetched the same run")

  Smoke.step("Run INPUT record")

  input =
    Smoke.ok!(
      KeyValueStores.get_record(run.default_key_value_store_id, "INPUT", config: config),
      "get INPUT"
    )

  Smoke.check(input["message"] == message, "INPUT contains the message we sent")

  Smoke.step("Logs.get/2")
  log = Smoke.ok!(Logs.get(run.id, config: config), "get log")
  Smoke.info("#{log |> String.split("\n", trim: true) |> length()} lines")
  Smoke.check(log =~ message, "the log contains the message")

  Smoke.step("Logs.stream/2 (finished run: the whole log, then the stream ends)")
  stream = Smoke.ok!(Logs.stream(run.id, config: config), "stream log")
  streamed = Enum.join(stream)
  Smoke.check(streamed =~ message, "the streamed log contains the message")

  Smoke.step("Actors.start/3, Runs.abort/2, Runs.wait_for_finish/2")

  started =
    Smoke.ok!(Actors.start(actor, %{"message" => message}, config: config, memory: 256), "start")

  Smoke.defer("delete run #{started.id}", fn -> Smoke.delete_run(started.id, config) end)

  Smoke.check(
    started.status in ["READY", "RUNNING"],
    "start/3 returned right away (#{started.status})"
  )

  aborted = Smoke.ok!(Runs.abort(started.id, config: config), "abort")
  Smoke.info("after abort: #{aborted.status}")

  final = Smoke.ok!(Runs.wait_for_finish(started.id, config: config, wait_secs: 120), "wait")

  Smoke.check(
    Runs.finished?(final),
    "wait_for_finish/2 returned a finished run (#{final.status})"
  )

  Smoke.check(
    final.status in ["ABORTED", "SUCCEEDED"],
    "aborted (or it finished before the abort arrived)"
  )

  Smoke.step("Errors")

  Smoke.check(
    match?(
      {:error, %ApifyClient.Error{type: :not_found_error}},
      Actors.get("apify/does-not-exist-#{System.unique_integer([:positive])}", config: config)
    ),
    "a missing Actor is {:error, %ApifyClient.Error{type: :not_found_error}}"
  )
end)
