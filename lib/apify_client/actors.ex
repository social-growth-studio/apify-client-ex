defmodule ApifyClient.Actors do
  @moduledoc """
  Run Actors.

  Actors can be referred to by ID (`"vKg4IjxZbEYTYeW8T"`) or by name, as
  `"username/actor-name"` or `"username~actor-name"`.

      # Start a run and return right away
      {:ok, run} = ApifyClient.Actors.start("apify/web-scraper", %{"startUrls" => [...]})

      # Start a run and wait for it to finish
      {:ok, run} = ApifyClient.Actors.call("apify/web-scraper", input, memory: 1024)
      {:ok, items} = ApifyClient.Datasets.list_items(run.default_dataset_id)

  Functions take the connection options described in `ApifyClient.Client`
  (`:token`, `:config`, ...) next to their own. For everything else about
  Actors, see `ApifyClient.API.Actors` and the modules below it.
  """

  alias ApifyClient.API
  alias ApifyClient.API.Actors.Runs, as: ActorRuns
  alias ApifyClient.Client
  alias ApifyClient.Config
  alias ApifyClient.Error
  alias ApifyClient.JSON
  alias ApifyClient.Runs
  alias ApifyClient.Schemas.ActorResource
  alias ApifyClient.Schemas.Run

  @doc """
  Starts an Actor and returns the run without waiting for it to finish.

  `input` is the Actor input: a map (sent as JSON with the keys as given, so use
  the names the Actor expects, usually camelCase), a binary with
  `:content_type`, or `nil` to use the Actor's default input.

  ## Options

    * `:build` - build tag or number to run (default: the Actor's default build)
    * `:memory` - memory limit in megabytes (a power of 2, at least 128)
    * `:timeout` - run timeout in seconds
    * `:max_items` - maximum number of dataset items charged (pay-per-result Actors)
    * `:max_total_charge_usd` - maximum total cost of the run (pay-per-event Actors)
    * `:restart_on_error` - restart the run if it fails
    * `:wait_for_finish` - seconds (at most 60) the API waits for the run to
      finish before responding
    * `:webhooks` - webhooks for this run, as a list of maps (for example
      `[%{"eventTypes" => ["ACTOR.RUN.SUCCEEDED"], "requestUrl" => url}]`)
    * `:content_type` - content type of a binary `input`
  """
  @spec start(String.t(), term, keyword) :: {:ok, Run.t()} | {:error, Error.t()}
  def start(actor_id, input \\ nil, opts \\ []) do
    opts = encode_webhooks(opts)
    ActorRuns.create(safe_id(actor_id), input, opts)
  end

  @doc """
  Starts an Actor and waits for the run to finish.

  Takes the options of `start/3`, plus:

    * `:wait_secs` - stop waiting after this many seconds and return the run as
      it is then; check it with `ApifyClient.Runs.finished?/1`. Default: wait as
      long as it takes.

  The run is returned whatever its final status; use
  `ApifyClient.Runs.succeeded?/1` to check it.
  """
  @spec call(String.t(), term, keyword) :: {:ok, Run.t()} | {:error, Error.t()}
  def call(actor_id, input \\ nil, opts \\ []) do
    {wait_opts, start_opts} = Keyword.split(opts, [:wait_secs, :poll_interval_ms])

    with {:ok, run} <- start(actor_id, input, Keyword.delete(start_opts, :wait_for_finish)) do
      Runs.wait_for_finish(run.id, Client.connection_opts(opts) ++ wait_opts)
    end
  end

  @doc "Gets an Actor."
  @spec get(String.t(), keyword) :: {:ok, ActorResource.t()} | {:error, Error.t()}
  def get(actor_id, opts \\ []), do: API.Actors.get(safe_id(actor_id), opts)

  @doc """
  Converts an Actor name to the form used in API paths: `"username/actor-name"`
  becomes `"username~actor-name"`. IDs are returned unchanged.

      iex> ApifyClient.Actors.safe_id("apify/web-scraper")
      "apify~web-scraper"
  """
  @spec safe_id(String.t()) :: String.t()
  def safe_id(actor_id) when is_binary(actor_id), do: String.replace(actor_id, "/", "~")

  # The API takes webhooks as base64-encoded JSON.
  defp encode_webhooks(opts) do
    case Keyword.get(opts, :webhooks) do
      webhooks when is_list(webhooks) ->
        %Config{json_library: json_library} = Client.config(opts)
        encoded = json_library |> JSON.encode!(webhooks) |> Base.encode64()
        Keyword.put(opts, :webhooks, encoded)

      _other ->
        opts
    end
  end
end
