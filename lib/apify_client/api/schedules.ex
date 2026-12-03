defmodule ApifyClient.API.Schedules do
  @moduledoc """
  Provides API endpoints related to api/schedules
  """

  @default_client ApifyClient.Client

  @doc """
  Create schedule

  Creates a new schedule with settings provided by the schedule object passed
  as JSON in the payload. The response is the created schedule object.

  The request needs to specify the `Content-Type: application/json` HTTP header!

  When providing your API authentication token, we recommend using the
  request's `Authorization` header, rather than the URL.
  For details, see [Authentication](https://docs.apify.com/api/v2#authentication).

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec create(body :: ApifyClient.Schemas.CreateOrUpdateScheduleRequest.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.ScheduleResponse.t()} | {:error, ApifyClient.Error.t()}
  def create(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {ApifyClient.API.Schedules, :create},
      url: "/v2/schedules",
      body: body,
      method: :post,
      request: [{"application/json", {ApifyClient.Schemas.CreateOrUpdateScheduleRequest, :t}}],
      response: [
        {201, {ApifyClient.Schemas.ScheduleResponse, :t}},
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
  Delete schedule

  Deletes a schedule.
  """
  @spec delete(schedule_id :: String.t(), opts :: keyword) ::
          {:ok, map} | {:error, ApifyClient.Error.t()}
  def delete(schedule_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [schedule_id: schedule_id],
      call: {ApifyClient.API.Schedules, :delete},
      url: "/v2/schedules/#{URI.encode(to_string(schedule_id), &URI.char_unreserved?/1)}",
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

  @doc """
  Get schedule

  Gets the schedule object with all details.
  """
  @spec get(schedule_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.ScheduleResponse.t()} | {:error, ApifyClient.Error.t()}
  def get(schedule_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [schedule_id: schedule_id],
      call: {ApifyClient.API.Schedules, :get},
      url: "/v2/schedules/#{URI.encode(to_string(schedule_id), &URI.char_unreserved?/1)}",
      method: :get,
      response: [
        {200, {ApifyClient.Schemas.ScheduleResponse, :t}},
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
  Invoke schedule

  Immediately runs all actions of the schedule, the same way as the **Run now** button in Apify Console.

  The invocation is recorded in the [schedule log](https://docs.apify.com/api/v2/schedule-log-get). It doesn't change the schedule's
  `lastRunAt` or `nextRunAt`. The response doesn't contain the started runs.

  """
  @spec invoke(schedule_id :: String.t(), opts :: keyword) ::
          {:ok, map} | {:error, ApifyClient.Error.t()}
  def invoke(schedule_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [schedule_id: schedule_id],
      call: {ApifyClient.API.Schedules, :invoke},
      url: "/v2/schedules/#{URI.encode(to_string(schedule_id), &URI.char_unreserved?/1)}/invoke",
      method: :post,
      response: [
        {201, :map},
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
  Get list of schedules

  Gets the list of schedules that the user created.

  The endpoint supports pagination using the `limit` and `offset` parameters.
  It will not return more than 1000 records.

  By default, the records are sorted by the `createdAt` field in ascending
  order. To sort the records in descending order, use the `desc=1` parameter.

  ## Options

    * `offset`: Number of items that should be skipped at the start. The default value is `0`.
      
    * `limit`: Maximum number of items to return. The default value as well as the maximum is `1000`.
      
    * `desc`: If `true` or `1` then the objects are sorted by the `createdAt` field in
      descending order. By default, they are sorted in ascending order.
      

  """
  @spec list(opts :: keyword) ::
          {:ok, ApifyClient.Schemas.ListOfSchedulesResponse.t()} | {:error, ApifyClient.Error.t()}
  def list(opts \\ []) do
    client = opts[:client] || @default_client

    query =
      for {key, name} <- [desc: "desc", limit: "limit", offset: "offset"],
          Keyword.has_key?(opts, key) do
        {name, Keyword.fetch!(opts, key)}
      end

    client.request(%{
      args: [],
      call: {ApifyClient.API.Schedules, :list},
      url: "/v2/schedules",
      method: :get,
      query: query,
      response: [
        {200, {ApifyClient.Schemas.ListOfSchedulesResponse, :t}},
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
  Get schedule log

  Gets the schedule log as a JSON array containing information about up to a
  1000 invocations of the schedule.

  """
  @spec log(schedule_id :: String.t(), opts :: keyword) ::
          {:ok, ApifyClient.Schemas.ScheduleLogResponse.t()} | {:error, ApifyClient.Error.t()}
  def log(schedule_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [schedule_id: schedule_id],
      call: {ApifyClient.API.Schedules, :log},
      url: "/v2/schedules/#{URI.encode(to_string(schedule_id), &URI.char_unreserved?/1)}/log",
      method: :get,
      response: [
        {200, {ApifyClient.Schemas.ScheduleLogResponse, :t}},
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
  Update schedule

  Updates a schedule using values specified by a schedule object passed as
  JSON in the POST payload. If the object does not define a specific property,
  its value will not be updated.

  The response is the full schedule object as returned by the
  [Get schedule](https://docs.apify.com/api/v2/schedule-get) endpoint.

  **The request needs to specify the `Content-Type: application/json` HTTP
  header!**

  When providing your API authentication token, we recommend using the
  request's `Authorization` header, rather than the URL.
  For details, see [Authentication](https://docs.apify.com/api/v2#authentication).

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec update(
          schedule_id :: String.t(),
          body :: ApifyClient.Schemas.CreateOrUpdateScheduleRequest.t(),
          opts :: keyword
        ) :: {:ok, ApifyClient.Schemas.ScheduleResponse.t()} | {:error, ApifyClient.Error.t()}
  def update(schedule_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [schedule_id: schedule_id, body: body],
      call: {ApifyClient.API.Schedules, :update},
      url: "/v2/schedules/#{URI.encode(to_string(schedule_id), &URI.char_unreserved?/1)}",
      body: body,
      method: :put,
      request: [{"application/json", {ApifyClient.Schemas.CreateOrUpdateScheduleRequest, :t}}],
      response: [
        {200, {ApifyClient.Schemas.ScheduleResponse, :t}},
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
end
