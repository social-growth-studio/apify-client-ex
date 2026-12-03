defmodule ApifyClient.API.ActorTasks.Input do
  @moduledoc """
  Provides API endpoints related to api/actor tasks/input
  """

  @default_client ApifyClient.Client

  @doc """
  Get Actor task input

  Returns the input of a given task.
  """
  @spec get(actor_task_id :: String.t(), opts :: keyword) ::
          {:ok, map} | {:error, ApifyClient.Error.t()}
  def get(actor_task_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [actor_task_id: actor_task_id],
      call: {ApifyClient.API.ActorTasks.Input, :get},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/input",
      method: :get,
      response: [
        {200, :map},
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
  Update Actor task input

  Updates the input of a task using values specified by an object passed as
  JSON in the PUT payload.

  If the object does not define a specific property, its value is not updated.

  The response is the full task input as returned by the
  [Get Actor task input](https://docs.apify.com/api/v2/actor-task-input-get) endpoint.

  The request needs to specify the `Content-Type: application/json` HTTP
  header!

  When providing your API authentication token, we recommend using the
  request's `Authorization` header, rather than the URL.
  For details, see [Authentication](https://docs.apify.com/api/v2#authentication).

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec update(actor_task_id :: String.t(), body :: map, opts :: keyword) ::
          {:ok, map} | {:error, ApifyClient.Error.t()}
  def update(actor_task_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [actor_task_id: actor_task_id, body: body],
      call: {ApifyClient.API.ActorTasks.Input, :update},
      url:
        "/v2/actor-tasks/#{URI.encode(to_string(actor_task_id), &URI.char_unreserved?/1)}/input",
      body: body,
      method: :put,
      request: [{"application/json", :map}],
      response: [
        {200, :map},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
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
end
