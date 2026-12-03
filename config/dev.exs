import Config

# Code generation for the Apify API. `mix apify.gen` reads openapi/apify.json
# (refreshed by `mix apify.spec.update`) and writes the operation modules to
# lib/apify_client/api/ and the schema structs to lib/apify_client/schemas/.
#
# Naming and casing are handled by the plugins in dev/:
#
#   * ApifyClient.Generator.Processor - module and function names derived from
#     the URL path (`GET /v2/actor-runs/{runId}` => `ApifyClient.API.ActorRuns.get/2`)
#   * ApifyClient.Generator.Renderer - snake_case fields, arguments and options,
#     with the API's own names kept for the wire
config :oapi_generator,
  apify: [
    processor: ApifyClient.Generator.Processor,
    renderer: ApifyClient.Generator.Renderer,
    ignore: [:deprecated_operations],
    output: [
      base_module: ApifyClient,
      location: "lib",
      operation_subdirectory: "apify_client",
      schema_subdirectory: "apify_client",
      default_client: ApifyClient.Client,
      types: [error: {ApifyClient.Error, :t}]
    ],
    naming: [
      operation_use_tags: false
    ]
  ]
