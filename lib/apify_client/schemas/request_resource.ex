defmodule ApifyClient.Schemas.RequestResource do
  @moduledoc """
  Provides struct and type for a Schemas.RequestResource
  """

  @type t :: %__MODULE__{
          error_messages: [String.t()] | nil,
          handled_at: DateTime.t() | nil,
          headers: map | nil,
          id: String.t() | nil,
          loaded_url: String.t() | nil,
          lock_by_client: String.t() | nil,
          lock_expires_at: DateTime.t() | nil,
          method: map | nil,
          no_retry: boolean | nil,
          payload: map | String.t() | nil,
          retry_count: integer | nil,
          unique_key: String.t() | nil,
          url: String.t() | nil,
          user_data: map | nil
        }

  defstruct [
    :error_messages,
    :handled_at,
    :headers,
    :id,
    :loaded_url,
    :lock_by_client,
    :lock_expires_at,
    :method,
    :no_retry,
    :payload,
    :retry_count,
    :unique_key,
    :url,
    :user_data
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      error_messages: {:union, [[:string], :null]},
      handled_at: {:union, [{:string, "date-time"}, :null]},
      headers: {:union, [:map, :null]},
      id: :string,
      loaded_url: {:union, [:string, :null]},
      lock_by_client: :string,
      lock_expires_at: {:string, "date-time"},
      method: :map,
      no_retry: {:union, [:boolean, :null]},
      payload: {:union, [:map, :string, :null]},
      retry_count: :integer,
      unique_key: :string,
      url: :string,
      user_data: :map
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      error_messages: "errorMessages",
      handled_at: "handledAt",
      headers: "headers",
      id: "id",
      loaded_url: "loadedUrl",
      lock_by_client: "lockByClient",
      lock_expires_at: "lockExpiresAt",
      method: "method",
      no_retry: "noRetry",
      payload: "payload",
      retry_count: "retryCount",
      unique_key: "uniqueKey",
      url: "url",
      user_data: "userData"
    ]
  end
end
