defmodule ApifyClient.Schemas.DecodeAndVerifyResult do
  @moduledoc """
  Provides struct and type for a Schemas.DecodeAndVerifyResult
  """

  @type t :: %__MODULE__{
          decoded: map,
          encoded_by_user_id: String.t() | nil,
          is_verified_user: boolean
        }

  defstruct [:decoded, :encoded_by_user_id, :is_verified_user]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [decoded: :map, encoded_by_user_id: {:union, [:string, :null]}, is_verified_user: :boolean]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      decoded: "decoded",
      encoded_by_user_id: "encodedByUserId",
      is_verified_user: "isVerifiedUser"
    ]
  end
end
