defmodule ApifyClient.API.Tools do
  @moduledoc """
  Provides API endpoints related to api/tools
  """

  @default_client ApifyClient.Client

  @doc """
  Decode and verify object

  Decodes and verifies an encoded value previously created by the
  encode-and-sign endpoint. Returns the original decoded object along with
  information about the user who encoded it and whether that user is verified.

  **Important**: The request must specify the `Content-Type: application/json`
  HTTP header.

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec decode_and_verify(
          body :: map | ApifyClient.Schemas.DecodeAndVerifyRequest.t(),
          opts :: keyword
        ) ::
          {:ok, ApifyClient.Schemas.DecodeAndVerifyResult.t()} | {:error, ApifyClient.Error.t()}
  def decode_and_verify(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {ApifyClient.API.Tools, :decode_and_verify},
      url: "/v2/tools/decode-and-verify",
      body: body,
      method: :post,
      request: [{"application/json", {ApifyClient.Schemas.DecodeAndVerifyRequest, :t}}],
      response: [
        {200, {ApifyClient.Schemas.DecodeAndVerifyResponse, :t}},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {413, {ApifyClient.Schemas.ErrorResponse, :t}},
        {415, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Encode and sign object

  Encodes and signs any JSON object. The encoded value includes a signature
  tied to the authenticated user's ID, which can later be verified using the
  decode-and-verify endpoint.

  **Important**: The request must specify the `Content-Type: application/json`
  HTTP header.

  ## Request Body

  **Content Types**: `application/json`

  """
  @spec encode_and_sign(body :: map, opts :: keyword) ::
          {:ok, ApifyClient.Schemas.EncodeAndSignResult.t()} | {:error, ApifyClient.Error.t()}
  def encode_and_sign(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {ApifyClient.API.Tools, :encode_and_sign},
      url: "/v2/tools/encode-and-sign",
      body: body,
      method: :post,
      request: [{"application/json", :map}],
      response: [
        {200, {ApifyClient.Schemas.EncodeAndSignResponse, :t}},
        {400, {ApifyClient.Schemas.ErrorResponse, :t}},
        {401, {ApifyClient.Schemas.ErrorResponse, :t}},
        {403, {ApifyClient.Schemas.ErrorResponse, :t}},
        {405, {ApifyClient.Schemas.ErrorResponse, :t}},
        {413, {ApifyClient.Schemas.ErrorResponse, :t}},
        {415, {ApifyClient.Schemas.ErrorResponse, :t}},
        {429, {ApifyClient.Schemas.ErrorResponse, :t}}
      ],
      opts: opts
    })
  end
end
