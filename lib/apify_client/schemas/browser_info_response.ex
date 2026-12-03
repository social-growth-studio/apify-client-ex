defmodule ApifyClient.Schemas.BrowserInfoResponse do
  @moduledoc """
  Provides struct and type for a Schemas.BrowserInfoResponse
  """

  @type t :: %__MODULE__{
          body_length: integer,
          client_ip: String.t() | nil,
          country_code: String.t() | nil,
          headers: map | nil,
          method: String.t(),
          raw_headers: [String.t()] | nil
        }

  defstruct [:body_length, :client_ip, :country_code, :headers, :method, :raw_headers]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      body_length: :integer,
      client_ip: {:union, [:string, :null]},
      country_code: {:union, [:string, :null]},
      headers: :map,
      method: :string,
      raw_headers: [:string]
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      body_length: "bodyLength",
      client_ip: "clientIp",
      country_code: "countryCode",
      headers: "headers",
      method: "method",
      raw_headers: "rawHeaders"
    ]
  end
end
