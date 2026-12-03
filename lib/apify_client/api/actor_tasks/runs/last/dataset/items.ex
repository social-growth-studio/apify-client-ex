defmodule ApifyClient.API.ActorTasks.Runs.Last.Dataset.Items do
  @moduledoc """
  Provides API endpoints related to api/actor tasks/runs/last/dataset/items
  """

  @default_client ApifyClient.Client

  @doc """
  Store items in the default dataset of an Actor task's last run

  Appends an item or an array of items to the end of the last Actor task run's default dataset.

  This endpoint is a shortcut that resolves the last task run's `defaultDatasetId` and proxies to the
  [Store items in dataset](https://docs.apify.com/api/v2/dataset-items-post) endpoint.

  To save bandwidth and speed up your upload, you can send the request payload compressed and set the `Content-Encoding` header accordingly.

  Below is a list of supported `Content-Encoding` types.

  * Brotli: `Content-Encoding: br`
  * Gzip: `Content-Encoding: gzip`
  * Zstandard: `Content-Encoding: zstd`
  * Deflate: `Content-Encoding: deflate`

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec create(actor_task_id :: String.t(), body :: map | [map], opts :: keyword) ::
          {:ok, map} | {:error, ApifyClient.Error.t()}
  def create(actor_task_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [origin: "origin", status: "status"], Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id, body: body],
      call: {ApifyClient.API.ActorTasks.Runs.Last.Dataset.Items, :create},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/dataset/items",
      body: body,
      method: :post,
      query: query,
      request: [{"application/json", {:union, [:map, [:map]]}}],
      response: [
        {201, :map},
        {400,
         {:union,
          [
            {ApifyClient.Schemas.ErrorResponse, :t},
            {ApifyClient.Schemas.PutItemsErrorResponse, :t}
          ]}},
        {401, {ApifyClient.Schemas.ErrorResponse, :t}},
        {403, {ApifyClient.Schemas.ErrorResponse, :t}},
        {404, {ApifyClient.Schemas.ErrorResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {413, {ApifyClient.Schemas.ErrorResponse, :t}},
        {415, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get the default dataset items from an Actor task's last run

  Returns data stored in the default dataset of the last Actor task run in the desired format.

  This endpoint is a shortcut that resolves the last task run's `defaultDatasetId` and proxies to the
  [Get dataset items](https://docs.apify.com/api/v2/dataset-items-get) endpoint.

  ## Options

    * `status`: Filter for the run status.
    * `origin`: Filter for the run origin, i.e. the means by which the run was started.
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
      
    * `signature`: Signature used for the access.

  """
  @spec list(actor_task_id :: String.t(), opts :: keyword) ::
          {:ok, String.t() | [map]} | {:error, ApifyClient.Error.t()}
  def list(actor_task_id, opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [
            attachment: "attachment",
            bom: "bom",
            clean: "clean",
            delimiter: "delimiter",
            desc: "desc",
            feed_description: "feedDescription",
            feed_title: "feedTitle",
            fields: "fields",
            flatten: "flatten",
            format: "format",
            limit: "limit",
            offset: "offset",
            omit: "omit",
            origin: "origin",
            output_fields: "outputFields",
            signature: "signature",
            simplified: "simplified",
            skip_empty: "skipEmpty",
            skip_failed_pages: "skipFailedPages",
            skip_header_row: "skipHeaderRow",
            skip_hidden: "skipHidden",
            status: "status",
            unwind: "unwind",
            view: "view",
            xml_root: "xmlRoot",
            xml_row: "xmlRow"
          ],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [actor_task_id: actor_task_id],
      call: {ApifyClient.API.ActorTasks.Runs.Last.Dataset.Items, :list},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/runs/last/dataset/items",
      method: :get,
      query: query,
      response: [
        {200, {:union, [:string, [:map]]}},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
        {401, {ApifyClient.Schemas.ErrorResponse, :t}},
        {402, {ApifyClient.Schemas.ErrorResponse, :t}},
        {403, {ApifyClient.Schemas.ErrorResponse, :t}},
        {404, {ApifyClient.Schemas.ErrorResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end
end
