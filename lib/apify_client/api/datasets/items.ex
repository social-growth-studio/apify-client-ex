defmodule ApifyClient.API.Datasets.Items do
  @moduledoc """
  Provides API endpoints related to api/datasets/items
  """

  @default_client ApifyClient.Client

  @doc """
  Store items in dataset

  Appends an item or an array of items to the end of the dataset.
  The POST payload is a JSON object or a JSON array of objects to save into the dataset.

  If the data you attempt to store in the dataset is invalid (meaning any of the items received by the API fails the validation), the whole request is discarded and the API will return a response with status code 400.
  For more information about dataset schema validation, see [Dataset schema](https://docs.apify.com/platform/actors/development/actor-definition/dataset-schema/validation).

  **IMPORTANT:** The limit of request payload size for the dataset is 5 MB. If the array exceeds the size, you'll need to split it into a number of smaller arrays.

  To save bandwidth and speed up your upload, you can send the request payload compressed and set the `Content-Encoding` header accordingly.

  Below is a list of supported `Content-Encoding` types.

  * Brotli: `Content-Encoding: br`
  * Gzip: `Content-Encoding: gzip`
  * Zstandard: `Content-Encoding: zstd`
  * Deflate: `Content-Encoding: deflate`

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec create(dataset_id :: String.t(), body :: map | [map], opts :: keyword) ::
          {:ok, map | nil} | {:error, ApifyClient.Error.t()}
  def create(dataset_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [dataset_id: dataset_id, body: body],
      call: {ApifyClient.API.Datasets.Items, :create},
      url: "/v2/datasets/#{URI.encode(to_string(dataset_id), &URI.char_unreserved?/1)}/items",
      body: body,
      method: :post,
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
  Get dataset items headers

  Returns only the HTTP headers for the dataset items endpoint, without the response body.
  This is useful to check pagination metadata or verify access without downloading the full dataset.

  ## Options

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
  @spec head(dataset_id :: String.t(), opts :: keyword) :: :ok | {:error, ApifyClient.Error.t()}
  def head(dataset_id, opts \\ []) do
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
            output_fields: "outputFields",
            signature: "signature",
            simplified: "simplified",
            skip_empty: "skipEmpty",
            skip_failed_pages: "skipFailedPages",
            skip_header_row: "skipHeaderRow",
            skip_hidden: "skipHidden",
            unwind: "unwind",
            view: "view",
            xml_root: "xmlRoot",
            xml_row: "xmlRow"
          ],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [dataset_id: dataset_id],
      call: {ApifyClient.API.Datasets.Items, :head},
      url: "/v2/datasets/#{URI.encode(to_string(dataset_id), &URI.char_unreserved?/1)}/items",
      method: :head,
      query: query,
      response: [
        {200, :null},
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
  Get dataset items

  Returns data stored in the dataset in a desired format.

  ### Response format

  The format of the response depends on <code>format</code> query parameter.

  The <code>format</code> parameter can have one of the following values:
  <code>json</code>, <code>jsonl</code>, <code>xml</code>, <code>html</code>,
  <code>csv</code>, <code>xlsx</code> and <code>rss</code>.

  The following table describes how each format is treated.

  <table>
    <tr>
      <th>Format</th>
      <th>Items</th>
    </tr>
    <tr>
      <td><code>json</code></td>
      <td rowspan="3">The response is a JSON, JSONL or XML array of raw item objects.</td>
    </tr>
    <tr>
      <td><code>jsonl</code></td>
    </tr>
    <tr>
      <td><code>xml</code></td>
    </tr>
    <tr>
      <td><code>html</code></td>
      <td rowspan="3">The response is a HTML, CSV or XLSX table, where columns correspond to the
      properties of the item and rows correspond to each dataset item.</td>
    </tr>
    <tr>
      <td><code>csv</code></td>
    </tr>
    <tr>
      <td><code>xlsx</code></td>
    </tr>
    <tr>
      <td><code>rss</code></td>
      <td colspan="2">The response is a RSS file. Each item is displayed as child elements of one
      <code>&lt;item&gt;</code>.</td>
    </tr>
  </table>

  Note that CSV, XLSX and HTML tables are limited to 2000 columns and the column names cannot be longer than 200 characters.
  JSON, XML and RSS formats do not have such restrictions.

  ### Hidden fields

  The top-level fields starting with the `#` character are considered hidden.
  These are useful to store debugging information and can be omitted from the output by providing the `skipHidden=1` or `clean=1` query parameters.
  For example, if you store the following object to the dataset:

  ```
  {
      productName: "iPhone Xs",
      description: "Welcome to the big screens."
      #debug: {
          url: "https://www.apple.com/lae/iphone-xs/",
          crawledAt: "2019-01-21T16:06:03.683Z"
      }
  }
  ```

  The `#debug` field will be considered as hidden and can be omitted from the
  results. This is useful to
  provide nice cleaned data to end users, while keeping debugging info
  available if needed. The Dataset object
  returned by the API contains the number of such clean items in the`dataset.cleanItemCount` property.

  ### XML format extension

  When exporting results to XML or RSS formats, the names of object properties become XML tags and the corresponding values become tag's children. For example, the following JavaScript object:

  ```
  {
      name: "Paul Newman",
      address: [
          { type: "home", street: "21st", city: "Chicago" },
          { type: "office", street: null, city: null }
      ]
  }
  ```

  will be transformed to the following XML snippet:

  ```
  <name>Paul Newman</name>
  <address>
    <type>home</type>
    <street>21st</street>
    <city>Chicago</city>
  </address>
  <address>
    <type>office</type>
    <street/>
    <city/>
  </address>
  ```

  If the JavaScript object contains a property named `@` then its sub-properties are exported as attributes of the parent XML
  element.
  If the parent XML element does not have any child elements then its value is taken from a JavaScript object property named `#`.

  For example, the following JavaScript object:

  ```
  {
    "address": [{
      "@": {
        "type": "home"
      },
      "street": "21st",
      "city": "Chicago"
    },
    {
      "@": {
        "type": "office"
      },
      "#": 'unknown'
    }]
  }
  ```

  will be transformed to the following XML snippet:

  ```
  <address type="home">
    <street>21st</street>
    <city>Chicago</city>
  </address>
  <address type="office">unknown</address>
  ```

  This feature is also useful to customize your RSS feeds generated for various websites.

  By default the whole result is wrapped in a `<items>` element and each page object is wrapped in a `<item>` element.
  You can change this using <code>xmlRoot</code> and <code>xmlRow</code> url parameters.

  ### Pagination

  The generated response supports [pagination](https://docs.apify.com/api/v2#pagination).
  The pagination is always performed with the granularity of a single item, regardless whether <code>unwind</code> parameter was provided.
  By default, the **Items** in the response are sorted by the time they were stored to the database, therefore you can use pagination to incrementally fetch the items as they are being added.
  No limit exists to how many items can be returned in one response.

  If you specify `desc=1` query parameter, the results are returned in the reverse order than they were stored (i.e. from newest to oldest items).
  Note that only the order of **Items** is reversed, but not the order of the `unwind` array elements.

  ## Options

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
  @spec list(dataset_id :: String.t(), opts :: keyword) ::
          {:ok, String.t() | [map]} | {:error, ApifyClient.Error.t()}
  def list(dataset_id, opts \\ []) do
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
            output_fields: "outputFields",
            signature: "signature",
            simplified: "simplified",
            skip_empty: "skipEmpty",
            skip_failed_pages: "skipFailedPages",
            skip_header_row: "skipHeaderRow",
            skip_hidden: "skipHidden",
            unwind: "unwind",
            view: "view",
            xml_root: "xmlRoot",
            xml_row: "xmlRow"
          ],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [dataset_id: dataset_id],
      call: {ApifyClient.API.Datasets.Items, :list},
      url: "/v2/datasets/#{URI.encode(to_string(dataset_id), &URI.char_unreserved?/1)}/items",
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
