# Smoke test for ApifyClient.Tasks against the real API.
#
#     APIFY_TOKEN="your-token" mix run examples/smoke/tasks.exs
#
# Creates a temporary task for the free `apify/hello-world` Actor, runs it
# twice (256 MB, a few seconds each), then deletes both runs and the task.
# Uses a tiny amount of platform compute.

Code.require_file("support.exs", __DIR__)

alias ApifyClient.{Actors, KeyValueStores, Runs, Tasks}
alias ApifyClient.API

Smoke.run(__ENV__.file, "ApifyClient.Tasks", fn config ->
  saved_message = "saved task input #{System.unique_integer([:positive])}"
  override_message = "override #{System.unique_integer([:positive])}"

  Smoke.step("Create a temporary task (generated API)")
  actor = Smoke.ok!(Actors.get("apify/hello-world", config: config), "get actor")
  me = Smoke.ok!(API.Users.Me.get(config: config), "get user")
  name = Smoke.unique_name("task")

  # The create body has no struct in the spec, so it's a plain map with the
  # API's own (camelCase) names.
  task =
    Smoke.ok!(
      API.Tasks.create(
        %{
          "actId" => actor.id,
          "name" => name,
          "input" => %{"message" => saved_message},
          "options" => %{"memoryMbytes" => 256}
        },
        config: config
      ),
      "create task"
    )

  Smoke.defer("delete task #{name}", fn -> API.Tasks.delete(task.id, config: config) end)
  Smoke.check(is_binary(task.id), "created #{me.username}/#{name} (#{task.id})")

  Smoke.step("Tasks.get/2 by name")
  fetched = Smoke.ok!(Tasks.get("#{me.username}/#{name}", config: config), "get task")
  Smoke.check(fetched.id == task.id, "\"username/task-name\" finds the task (sent as \"~\")")

  Smoke.step("Tasks.call/3 with the saved input")
  run = Smoke.ok!(Tasks.call(task.id, nil, config: config, wait_secs: 300), "call")
  Smoke.defer("delete run #{run.id}", fn -> Smoke.delete_run(run.id, config) end)
  Smoke.check(Runs.succeeded?(run), "run SUCCEEDED")
  Smoke.check(run.actor_task_id == task.id, "the run belongs to the task")

  input =
    Smoke.ok!(
      KeyValueStores.get_record(run.default_key_value_store_id, "INPUT", config: config),
      "get INPUT"
    )

  Smoke.check(input["message"] == saved_message, "nil input used the task's saved input")

  Smoke.step("Tasks.start/3 with an input override, then Runs.wait_for_finish/2")

  started =
    Smoke.ok!(
      Tasks.start("#{me.username}/#{name}", %{"message" => override_message}, config: config),
      "start"
    )

  Smoke.defer("delete run #{started.id}", fn -> Smoke.delete_run(started.id, config) end)

  Smoke.check(
    started.status in ["READY", "RUNNING"],
    "start/3 returned right away (#{started.status})"
  )

  finished = Smoke.ok!(Runs.wait_for_finish(started.id, config: config, wait_secs: 300), "wait")
  Smoke.check(Runs.succeeded?(finished), "run SUCCEEDED")

  input =
    Smoke.ok!(
      KeyValueStores.get_record(finished.default_key_value_store_id, "INPUT", config: config),
      "get INPUT"
    )

  Smoke.check(input["message"] == override_message, "the override replaced the saved message")
end)
