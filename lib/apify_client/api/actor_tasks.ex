defmodule ApifyClient.API.ActorTasks do
  @moduledoc """
  Provides API endpoints related to api/actor tasks
  """

  @default_client ApifyClient.Client

  @doc """
  Create Actor task

  Create a new task with settings specified by the object passed as JSON in
  the POST payload.

  The response is the full task object as returned by the
  [Get Actor task](https://docs.apify.com/api/v2/actor-task-get) endpoint.

  The request needs to specify the `Content-Type: application/json` HTTP header!

  When providing your API authentication token, we recommend using the
  request's `Authorization` header, rather than the URL.

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec create(body :: map, opts :: keyword) ::
          {:ok, ApifyClient.Schemas.TaskResponse.t()} | {:error, ApifyClient.Error.t()}
  def create(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {ApifyClient.API.ActorTasks, :create},
      url: "/v2/actor-tasks",
      body: body,
      method: :post,
      request: [{"application/json", :map}],
      response: [
        {201, {ApifyClient.Schemas.TaskResponse, :t}},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
        {401, {ApifyClient.Schemas.ErrorResponse, :t}},
        {403, {ApifyClient.Schemas.ErrorResponse, :t}},
        {404, {ApifyClient.Schemas.ErrorResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {409, {ApifyClient.Schemas.ErrorResponse, :t}},
        {413, {ApifyClient.Schemas.ErrorResponse, :t}},
        {415, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Delete Actor task

  Delete the task specified through the `actorTaskId` parameter.
  """
  @spec delete(actor_task_id :: String.t(), opts :: keyword) ::
          {:ok, map} | {:error, ApifyClient.Error.t()}
  def delete(actor_task_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [actor_task_id: actor_task_id],
      call: {ApifyClient.API.ActorTasks, :delete},
      url: "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}",
      method: :delete,
      response: [
        {204, :map},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
        {401, {ApifyClient.Schemas.ErrorResponse, :t}},
        {403, {ApifyClient.Schemas.ErrorResponse, :t}},
        {404, {ApifyClient.Schemas.ErrorResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end

  @type get_200_json_resp :: %{data: ApifyClient.Schemas.Task.t()}

  @doc """
  Get Actor task

  Get an object that contains all the details about a task.
  """
  @spec get(actor_task_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.API.ActorTasks.get_200_json_resp()} | {:error, ApifyClient.Error.t()}
  def get(actor_task_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [actor_task_id: actor_task_id],
      call: {ApifyClient.API.ActorTasks, :get},
      url: "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}",
      method: :get,
      response: [
        {200, {ApifyClient.API.ActorTasks, :get_200_json_resp}},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
        {401, {ApifyClient.Schemas.ErrorResponse, :t}},
        {403, {ApifyClient.Schemas.ErrorResponse, :t}},
        {404, {ApifyClient.Schemas.ErrorResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get list of Actor tasks

  Gets the complete list of tasks that a user has created or used.

  The response is a list of objects in which each object contains essential
  information about a single task.

  The endpoint supports pagination using the `limit` and `offset` parameters,
  and it does not return more than a 1000 records.

  By default, the records are sorted by the `createdAt` field in ascending
  order; therefore you can use pagination to incrementally fetch all tasks while new
  ones are still being created. To sort the records in descending order, use
  the `desc=1` parameter.

  ## Options

    * `offset`: Number of items that should be skipped at the start. The default value is `0`.
      
    * `limit`: Maximum number of items to return. The default value as well as the maximum is `1000`.
      
    * `desc`: If `true` or `1` then the objects are sorted by the `createdAt` field in
      descending order. By default, they are sorted in ascending order.
      

  """
  @spec list(opts :: keyword) ::
          {:ok, ApifyClient.Schemas.ListOfTasksResponse.t()} | {:error, ApifyClient.Error.t()}
  def list(opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [desc: "desc", limit: "limit", offset: "offset"],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [],
      call: {ApifyClient.API.ActorTasks, :list},
      url: "/v2/actor-tasks",
      method: :get,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.ListOfTasksResponse, :t}},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
        {401, {ApifyClient.Schemas.ErrorResponse, :t}},
        {403, {ApifyClient.Schemas.ErrorResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Run Actor task synchronously and get key-value store record

  Runs an Actor task and synchronously returns a key-value store record.

  The response contains the record stored under the `OUTPUT` key in the run's
  default key-value store. This is a legacy approach that has been replaced by
  the Actor [output object](https://docs.apify.com/platform/actors/development/actor-definition/output-schema#output-object-definition);
  Actors aren't required to store a record under this key, so the response may
  not contain any data. Use the `outputRecordKey` query parameter to return a
  different record.

  The run must finish in 300<!-- MAX_ACTOR_JOB_SYNC_WAIT_SECS --> seconds
  otherwise the HTTP request fails with a timeout error (this won't abort
  the run itself).

  Optionally, you can override the Actor input configuration by passing a JSON
  object as the POST payload and setting the `Content-Type: application/json` HTTP header.

  Note that if the object in the POST payload does not define a particular
  input property, the Actor run uses the default value defined by the task (or Actor's input
  schema if not defined by the task).

  Beware that it might be impossible to maintain an idle HTTP connection for
  an extended period, due to client timeout or network conditions. Make sure your HTTP client is
  configured to have a long enough connection timeout.

  If the connection breaks, you will not receive any information about the run
  and its status.

  Input fields from Actor task configuration can be overloaded with values
  passed as the POST payload.

  Just make sure to specify `Content-Type` header to be `application/json` and
  input to be an object.

  To run the task asynchronously, use the [Run Actor task](https://docs.apify.com/api/v2/actor-task-runs-post) API endpoint instead.

  ## Options

    * `timeout`: Optional timeout for the run, in seconds. By default, the run uses the timeout from its configuration.
      
    * `memory`: Memory limit for the run, in megabytes. You can set the amount of memory to a power of 2 with a minimum of 128.
      By default, the run uses the memory limit from its configuration. Don't change this value unless the Actor's
      documentation recommends it or you're aware of the consequences.
      
    * `max_items`: Specifies the maximum number of dataset items that will be charged for pay-per-result Actors.
      This does NOT guarantee that the Actor will return only this many items.
      It only ensures you won't be charged for more than this number of items.
      Only works for pay-per-result Actors.
      Value can be accessed in the actor run using `ACTOR_MAX_PAID_DATASET_ITEMS` environment variable.
      
    * `max_total_charge_usd`: Specifies the maximum total cost of the run.
      Use it to cap the total amount charged for all pricing models.
      You can access the maximum cost in your Actor
      by using the `ACTOR_MAX_TOTAL_CHARGE_USD` environment variable.
      
    * `restart_on_error`: Determines whether the run will be restarted if it fails.
      
    * `build`: Specifies the Actor build to run. It can be either a build tag or build number.
      By default, the run uses the build from its configuration (typically `latest`).
      
    * `output_record_key`: Key of the record from the run's default key-value store to return in the
      response. Defaults to `OUTPUT`. Actors aren't required to store a record
      under this key, so if it doesn't exist the response contains no data.
      
    * `webhooks`: Specifies optional webhooks associated with the Actor run, which can be used to receive a notification
      e.g. when the Actor finished or failed. The value is a Base64-encoded JSON array whose items follow
      the WebhookRepresentation schema. For more information, see
      [Webhooks documentation](https://docs.apify.com/platform/integrations/webhooks).
      

  ## Request Body

  **Content Types**: `*/*`, `application/json`

  """
  @spec run_sync(actor_task_id :: String.t(), body :: map, opts :: keyword) ::
          {:ok, map} | {:error, ApifyClient.Error.t()}
  def run_sync(actor_task_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [
            build: "build",
            max_items: "maxItems",
            max_total_charge_usd: "maxTotalChargeUsd",
            memory: "memory",
            output_record_key: "outputRecordKey",
            restart_on_error: "restartOnError",
            timeout: "timeout",
            webhooks: "webhooks"
          ],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id, body: body],
      call: {ApifyClient.API.ActorTasks, :run_sync},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/run-sync",
      body: body,
      method: :post,
      query: query,
      request: [{"*/*", :map}, {"application/json", :map}],
      response: [
        {201, :map},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
        {401, {ApifyClient.Schemas.ErrorResponse, :t}},
        {402, {ApifyClient.Schemas.ErrorResponse, :t}},
        {403, {ApifyClient.Schemas.ErrorResponse, :t}},
        {404, {ApifyClient.Schemas.ErrorResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {408, {ApifyClient.Schemas.ErrorResponse, :t}},
        {413, {ApifyClient.Schemas.ErrorResponse, :t}},
        {415, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Run Actor task synchronously and get dataset items

  Runs an Actor task and synchronously returns its dataset items.

  The run must finish in 300<!-- MAX_ACTOR_JOB_SYNC_WAIT_SECS --> seconds
  otherwise the HTTP request fails with a timeout error (this won't abort
  the run itself).

  Optionally, you can override the Actor input configuration by passing a JSON
  object as the POST payload and setting the `Content-Type: application/json` HTTP header.

  Note that if the object in the POST payload does not define a particular
  input property, the Actor run uses the default value defined by the task (or the Actor's
  input schema if not defined by the task).

  You can send all the same options in parameters as the [Get dataset items](https://docs.apify.com/api/v2/dataset-items-get) API endpoint.

  Beware that it might be impossible to maintain an idle HTTP connection for
  an extended period, due to client timeout or network conditions. Make sure your HTTP client is
  configured to have a long enough connection timeout.

  If the connection breaks, you will not receive any information about the run
  and its status.

  Input fields from Actor task configuration can be overloaded with values
  passed as the POST payload.

  Just make sure to specify the `Content-Type` header as `application/json`
  and that the input is an object.

  To run the task asynchronously, use the [Run Actor task](https://docs.apify.com/api/v2/actor-task-runs-post) API endpoint instead.

  ## Options

    * `timeout`: Optional timeout for the run, in seconds. By default, the run uses the timeout from its configuration.
      
    * `memory`: Memory limit for the run, in megabytes. You can set the amount of memory to a power of 2 with a minimum of 128.
      By default, the run uses the memory limit from its configuration. Don't change this value unless the Actor's
      documentation recommends it or you're aware of the consequences.
      
    * `max_items`: Specifies the maximum number of dataset items that will be charged for pay-per-result Actors.
      This does NOT guarantee that the Actor will return only this many items.
      It only ensures you won't be charged for more than this number of items.
      Only works for pay-per-result Actors.
      Value can be accessed in the actor run using `ACTOR_MAX_PAID_DATASET_ITEMS` environment variable.
      
    * `max_total_charge_usd`: Specifies the maximum total cost of the run.
      Use it to cap the total amount charged for all pricing models.
      You can access the maximum cost in your Actor
      by using the `ACTOR_MAX_TOTAL_CHARGE_USD` environment variable.
      
    * `restart_on_error`: Determines whether the run will be restarted if it fails.
      
    * `build`: Specifies the Actor build to run. It can be either a build tag or build number.
      By default, the run uses the build from its configuration (typically `latest`).
      
    * `webhooks`: Specifies optional webhooks associated with the Actor run, which can be used to receive a notification
      e.g. when the Actor finished or failed. The value is a Base64-encoded JSON array whose items follow
      the WebhookRepresentation schema. For more information, see
      [Webhooks documentation](https://docs.apify.com/platform/integrations/webhooks).
      
    * `format`: Format of the results, possible values are: `json`, `jsonl`, `csv`, `html`, `xlsx`, `xml` and `rss`. The default value is `json`.
      
    * `clean`: If `true` or `1` then the API endpoint returns only non-empty items and skips hidden fields (i.e. fields starting with the # character).
      The `clean` parameter is just a shortcut for `skipHidden=true` and `skipEmpty=true` parameters.
      Note that since some objects might be skipped from the output, that the result might contain less items than the `limit` value.
      
    * `offset`: Number of items that should be skipped at the start. The default value is `0`.
      
    * `limit`: Maximum number of items to return. By default there is no limit.
    * `fields`: A comma-separated list of fields which should be picked from the items, only these fields will remain in the resulting record objects.
      Note that the fields in the outputted items are sorted the same way as they are specified in the `fields` query parameter.
      You can use this feature to effectively fix the output format.
      
    * `output_fields`: A comma-separated list of output field names that positionally rename the fields specified in the `fields` parameter.
      For example, `?fields=headline,url&outputFields=title,link` renames `headline` to `title` and `url` to `link` in the output.
      The number of names in `outputFields` must match the number of names in `fields`.
      Requires the `fields` parameter to be specified as well.
      
    * `omit`: A comma-separated list of fields which should be omitted from the items.
    * `unwind`: A comma-separated list of fields which should be unwound, in order which they should be processed. Each field should be either an array or an object.
      If the field is an array then every element of the array will become a separate record and merged with parent object.
      If the unwound field is an object then it is merged with the parent object.
      If the unwound field is missing or its value is neither an array nor an object and therefore cannot be merged with a parent object then the item gets preserved as it is.
      Note that the unwound items ignore the `desc` parameter.
      
    * `flatten`: A comma-separated list of fields which should transform nested objects into flat structures.
      
      For example, with `flatten="foo"` the object `{"foo":{"bar": "hello"}}` is turned into `{"foo.bar": "hello"}`.
      
      The original object with properties is replaced with the flattened object.
      
    * `desc`: By default, results are returned in the same order as they were stored.
      To reverse the order, set this parameter to `true` or `1`.
      
    * `attachment`: If `true` or `1` then the response will define the `Content-Disposition:
      attachment` header, forcing a web browser to download the file rather
      than to display it. By default this header is not present.
      
    * `delimiter`: A delimiter character for CSV files, only used if `format=csv`. You
      might need to URL-encode the character (e.g. use `%09` for tab or `%3B`
      for semicolon). The default delimiter is a simple comma (`,`).
      
    * `bom`: All text responses are encoded in UTF-8 encoding. By default, the
      `format=csv` files are prefixed with the UTF-8 Byte Order Mark (BOM), while `json`, `jsonl`, `xml`, `html` and `rss` files are not.
      
      If you want to override this default behavior, specify `bom=1` query parameter to include the BOM or `bom=0` to skip it.
      
    * `xml_root`: Overrides default root element name of `xml` output. By default the root element is `items`.
      
    * `xml_row`: Overrides default element name that wraps each page or page function result object in `xml` output. By default the element name is `item`.
      
    * `skip_header_row`: If `true` or `1` then header row in the `csv` format is skipped.
    * `skip_hidden`: If `true` or `1` then hidden fields are skipped from the output, i.e. fields starting with the `#` character.
      
    * `skip_empty`: If `true` or `1` then empty items are skipped from the output.
      
      Note that if used, the results might contain less items than the limit value.
      
    * `simplified`: If `true` or `1` then, the endpoint applies the `fields=url,pageFunctionResult,errorInfo`
      and `unwind=pageFunctionResult` query parameters. This feature is used to emulate simplified results provided by the
      legacy Apify Crawler product and it's not recommended to use it in new integrations.
      
    * `view`: Defines the view configuration for dataset items based on the schema definition.
      This parameter determines how the data will be filtered and presented.
      For complete specification details, see the [dataset schema documentation](https://docs.apify.com/storage/dataset-schema).
      
    * `skip_failed_pages`: If `true` or `1` then, the all the items with errorInfo property will be skipped from the output.
      
      This feature is here to emulate functionality of API version 1 used for the legacy Apify Crawler product and it's not recommended to use it in new integrations.
      
    * `feed_title`: Overrides the auto-generated RSS channel `<title>` element.
      Only used when `format=rss`. If not provided, the title defaults to `Dataset <label>`.
      
    * `feed_description`: Overrides the auto-generated RSS channel `<description>` element.
      Only used when `format=rss`. If not provided, the description defaults to `Items in dataset with id "<datasetId>".`
      

  ## Request Body

  **Content Types**: `*/*`, `application/json`

  """
  @spec run_sync_get_dataset_items(actor_task_id :: String.t(), body :: map, opts :: keyword) ::
          {:ok, map} | {:error, ApifyClient.Error.t()}
  def run_sync_get_dataset_items(actor_task_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [
            attachment: "attachment",
            bom: "bom",
            build: "build",
            clean: "clean",
            delimiter: "delimiter",
            desc: "desc",
            feed_description: "feedDescription",
            feed_title: "feedTitle",
            fields: "fields",
            flatten: "flatten",
            format: "format",
            limit: "limit",
            max_items: "maxItems",
            max_total_charge_usd: "maxTotalChargeUsd",
            memory: "memory",
            offset: "offset",
            omit: "omit",
            output_fields: "outputFields",
            restart_on_error: "restartOnError",
            simplified: "simplified",
            skip_empty: "skipEmpty",
            skip_failed_pages: "skipFailedPages",
            skip_header_row: "skipHeaderRow",
            skip_hidden: "skipHidden",
            timeout: "timeout",
            unwind: "unwind",
            view: "view",
            webhooks: "webhooks",
            xml_root: "xmlRoot",
            xml_row: "xmlRow"
          ],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id, body: body],
      call: {ApifyClient.API.ActorTasks, :run_sync_get_dataset_items},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/run-sync-get-dataset-items",
      body: body,
      method: :post,
      query: query,
      request: [{"*/*", :map}, {"application/json", :map}],
      response: [
        {201, :map},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
        {401, {ApifyClient.Schemas.ErrorResponse, :t}},
        {402, {ApifyClient.Schemas.ErrorResponse, :t}},
        {403, {ApifyClient.Schemas.ErrorResponse, :t}},
        {404, {ApifyClient.Schemas.ErrorResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {408, {ApifyClient.Schemas.ErrorResponse, :t}},
        {413, {ApifyClient.Schemas.ErrorResponse, :t}},
        {415, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end

  @type update_200_json_resp :: %{data: ApifyClient.Schemas.Task.t()}

  @doc """
  Update Actor task

  Update settings of a task using values specified by an object passed as JSON
  in the POST payload.

  If the object does not define a specific property, its value is not updated.

  The `publicConfig` field carries the display configuration of the task's public
  landing page, and `isPublic` publishes or unpublishes the task itself. Both require
  write permission to the task's Actor.

  To publish a task, its Actor must be public and both `publicConfig.inputSchemaFields` and
  `publicConfig.datasetView` must be set. Note that an Actor can have up to 10 published tasks
  and your account up to 100.
  If the task doesn't meet all these conditions, the request fails and no fields are updated,
  including those unrelated to publishing.

  Publishing lists the task among the Actor's examples and makes its input public, so anyone
  can view and copy it. The landing page itself is shown only while `publicConfig` still
  validates against the Actor's current build, so a new build can stop the page from being
  offered while the task stays published and copyable.

  The response is the full task object as returned by the
  [Get Actor task](https://docs.apify.com/api/v2/actor-task-get) endpoint.

  The request needs to specify the `Content-Type: application/json` HTTP
  header!

  When providing your API authentication token, we recommend using the
  request's `Authorization` header, rather than the URL.

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec update(
          actor_task_id :: String.t(),
          body :: ApifyClient.Schemas.UpdateTaskRequest.t(),
          opts :: keyword
        ) ::
          {:ok, ApifyClient.API.ActorTasks.update_200_json_resp()}
          | {:error, ApifyClient.Error.t()}
  def update(actor_task_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [actor_task_id: actor_task_id, body: body],
      call: {ApifyClient.API.ActorTasks, :update},
      url: "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}",
      body: body,
      method: :put,
      request: [{"application/json", {ApifyClient.Schemas.UpdateTaskRequest, :t}}],
      response: [
        {200, {ApifyClient.API.ActorTasks, :update_200_json_resp}},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
        {401, {ApifyClient.Schemas.ErrorResponse, :t}},
        {403, {ApifyClient.Schemas.ErrorResponse, :t}},
        {404, {ApifyClient.Schemas.ErrorResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {409, {ApifyClient.Schemas.ErrorResponse, :t}},
        {413, {ApifyClient.Schemas.ErrorResponse, :t}},
        {415, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(:get_200_json_resp) do
    [data: {ApifyClient.Schemas.Task, :t}]
  end

  def __fields__(:update_200_json_resp) do
    [data: {ApifyClient.Schemas.Task, :t}]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(:get_200_json_resp) do
    [data: "data"]
  end

  def __json_names__(:update_200_json_resp) do
    [data: "data"]
  end
end
