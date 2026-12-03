# Smoke test for ApifyClient.Builds and ApifyClient.Actors.build/3 against
# the real API.
#
#     APIFY_TOKEN="your-token" mix run examples/smoke/builds.exs
#
# 1. Read-only: fetches the default build of `apify/hello-world`.
# 2. Creates a temporary private Actor (a one-line Node.js script), builds it,
#    starts and aborts a second build, then deletes the Actor with its builds.
#    The builds use a small amount of platform compute (about a minute).

Code.require_file("support.exs", __DIR__)

alias ApifyClient.{Actors, Builds, Logs}
alias ApifyClient.API
alias ApifyClient.Schemas.{CreateActorRequest, CreateVersionRequest}

Smoke.run(__ENV__.file, "ApifyClient.Builds / Actors.build", fn config ->
  Smoke.step("Builds.get/2 and wait_for_finish/2 on an existing build (read-only)")

  default =
    Smoke.ok!(API.Actors.Builds.default("apify~hello-world", config: config), "default build")

  build = Smoke.ok!(Builds.get(default.id, config: config), "get build")

  Smoke.check(
    build.id == default.id and Builds.succeeded?(build),
    "build #{build.build_number} SUCCEEDED"
  )

  waited = Smoke.ok!(Builds.wait_for_finish(build.id, config: config, wait_secs: 10), "wait")
  Smoke.check(Builds.finished?(waited), "wait_for_finish/2 returns a finished build right away")

  Smoke.step("Create a temporary Actor (generated API, schema structs)")
  name = Smoke.unique_name("actor")

  source_files = [
    %{
      "name" => "main.js",
      "format" => "TEXT",
      "content" => ~s|console.log("apify_client smoke build");\n|
    },
    %{
      "name" => "Dockerfile",
      "format" => "TEXT",
      "content" => "FROM apify/actor-node:20\nCOPY . ./\nCMD [\"node\", \"main.js\"]\n"
    },
    %{
      "name" => ".actor/actor.json",
      "format" => "TEXT",
      "content" =>
        JSON.encode!(%{
          "actorSpecification" => 1,
          "name" => name,
          "version" => "0.0",
          "dockerfile" => "../Dockerfile"
        })
    }
  ]

  request = %CreateActorRequest{
    name: name,
    is_public: false,
    versions: [
      %CreateVersionRequest{
        version_number: "0.0",
        source_type: "SOURCE_FILES",
        build_tag: "latest",
        source_files: source_files
      }
    ]
  }

  actor = Smoke.ok!(API.Actors.create(request, config: config), "create actor")

  Smoke.defer("delete actor #{name} (and its builds)", fn ->
    API.Actors.delete(actor.id, config: config)
  end)

  Smoke.check(actor.name == name and actor.is_public == false, "created private Actor #{name}")

  Smoke.step("Actors.build/3 and Builds.wait_for_finish/2")
  started = Smoke.ok!(Actors.build(actor.id, "0.0", config: config, tag: "latest"), "build")

  Smoke.check(
    started.status in ["READY", "RUNNING"],
    "build/3 returned right away (#{started.status})"
  )

  finished =
    Smoke.ok!(
      Builds.wait_for_finish(started.id, config: config, wait_secs: 600),
      "wait for build"
    )

  Smoke.info("build #{finished.build_number}: #{finished.status}")

  unless Builds.succeeded?(finished) do
    {:ok, log} = Logs.get(finished.id, config: config)
    log |> String.split("\n", trim: true) |> Enum.take(-15) |> Enum.each(&Smoke.info("| " <> &1))
  end

  Smoke.check(Builds.succeeded?(finished), "the build SUCCEEDED")

  Smoke.step("Builds.abort/2")

  second =
    Smoke.ok!(Actors.build(actor.id, "0.0", config: config, use_cache: true), "second build")

  aborted = Smoke.ok!(Builds.abort(second.id, config: config), "abort")
  Smoke.info("after abort: #{aborted.status}")
  final = Smoke.ok!(Builds.wait_for_finish(second.id, config: config, wait_secs: 300), "wait")

  Smoke.check(
    final.status in ["ABORTED", "SUCCEEDED"],
    "aborted (or it finished before the abort arrived): #{final.status}"
  )
end)
