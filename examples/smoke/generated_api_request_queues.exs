# Smoke test for a part of the API without a hand-written wrapper: request
# queues, through the generated ApifyClient.API.RequestQueues.* modules.
#
#     APIFY_TOKEN="your-token" mix run examples/smoke/generated_api_request_queues.exs
#
# Creates one temporary request queue and deletes it at the end. Free.
#
# It shows the generated layer's conventions: path parameters as arguments,
# snake_case options (`forefront: true` is sent as `forefront=true`), schema
# structs as request bodies (snake_case fields, sent under the API's names)
# and decoded structs as responses.

Code.require_file("support.exs", __DIR__)

alias ApifyClient.API.RequestQueues
alias ApifyClient.Schemas.RequestWithoutId

Smoke.run(__ENV__.file, "Generated API: request queues", fn config ->
  Smoke.step("RequestQueues.create/1")

  queue =
    Smoke.ok!(
      RequestQueues.create(config: config, name: Smoke.unique_name("queue")),
      "create queue"
    )

  Smoke.defer("delete request queue #{queue.name}", fn ->
    RequestQueues.delete(queue.id, config: config)
  end)

  Smoke.check(
    is_binary(queue.id),
    "created #{queue.name} (#{queue.id}), a #{inspect(queue.__struct__)}"
  )

  Smoke.step("RequestQueues.Requests.create/3 with a schema struct")

  request = %RequestWithoutId{
    url: "https://example.com/one",
    unique_key: "https://example.com/one",
    method: "GET",
    user_data: %{"label" => "START", "depth" => 0}
  }

  registration =
    Smoke.ok!(RequestQueues.Requests.create(queue.id, request, config: config), "add request")

  Smoke.check(
    is_binary(registration.request_id) and registration.was_already_present == false,
    "added, request_id #{registration.request_id}"
  )

  again = Smoke.ok!(RequestQueues.Requests.create(queue.id, request, config: config), "add again")

  Smoke.check(
    again.was_already_present and again.request_id == registration.request_id,
    "adding the same unique_key again is deduplicated"
  )

  Smoke.step("RequestQueues.Requests.Batch.create/3 with plain maps (API names)")

  batch =
    for i <- 2..4 do
      %{
        "url" => "https://example.com/#{i}",
        "uniqueKey" => "https://example.com/#{i}",
        "method" => "GET"
      }
    end

  result =
    Smoke.ok!(RequestQueues.Requests.Batch.create(queue.id, batch, config: config), "batch add")

  Smoke.check(
    length(result.processed_requests) == 3 and result.unprocessed_requests == [],
    "3 processed, 0 unprocessed"
  )

  urgent = %RequestWithoutId{
    url: "https://example.com/urgent",
    unique_key: "urgent",
    method: "GET"
  }

  Smoke.ok!(
    RequestQueues.Requests.create(queue.id, urgent, config: config, forefront: true),
    "add to forefront"
  )

  Smoke.check(true, "forefront: true added a request to the front")

  Smoke.step("RequestQueues.Requests.get/3")

  fetched =
    Smoke.ok!(
      RequestQueues.Requests.get(queue.id, registration.request_id, config: config),
      "get request"
    )

  Smoke.check(fetched.url == "https://example.com/one", "url round-trips")

  Smoke.check(
    fetched.user_data == %{"label" => "START", "depth" => 0},
    "user_data round-trips (free-form map, string keys)"
  )

  Smoke.step("RequestQueues.Head.get/2")
  head = Smoke.ok!(RequestQueues.Head.get(queue.id, config: config, limit: 10), "head")
  urls = Enum.map(head.items, & &1.url)
  Smoke.info("head: #{inspect(urls)}")
  Smoke.check(length(urls) == 5, "5 requests in the queue")
  Smoke.check(hd(urls) == "https://example.com/urgent", "the forefront request is first")

  Smoke.step("RequestQueues.Head.lock/2 and Requests.Lock.delete/3")
  # A lock belongs to a client key; unlocking needs the same one.
  client_key = "apify-client-smoke"

  locked =
    Smoke.ok!(
      RequestQueues.Head.lock(queue.id,
        config: config,
        limit: 2,
        lock_secs: 60,
        client_key: client_key
      ),
      "lock head"
    )

  Smoke.check(
    length(locked.items) == 2 and locked.lock_secs == 60,
    "locked 2 requests for 60 s (lock_secs sent as lockSecs)"
  )

  Smoke.check(
    Enum.all?(locked.items, &match?(%DateTime{}, &1.lock_expires_at)),
    "lock_expires_at decoded as DateTime"
  )

  for item <- locked.items do
    Smoke.ok!(
      RequestQueues.Requests.Lock.delete(queue.id, item.id,
        config: config,
        client_key: client_key
      ),
      "unlock #{item.id}"
    )
  end

  Smoke.check(true, "unlocked both requests")

  Smoke.step("RequestQueues.get/2")
  info = Smoke.ok!(RequestQueues.get(queue.id, config: config), "get queue")

  Smoke.info(
    "total_request_count: #{info.total_request_count}, pending: #{info.pending_request_count}"
  )

  Smoke.check(info.id == queue.id, "fetched the queue")
end)
