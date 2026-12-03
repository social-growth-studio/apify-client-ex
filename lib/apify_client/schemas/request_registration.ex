defmodule ApifyClient.Schemas.RequestRegistration do
  @moduledoc """
  Provides struct and type for a Schemas.RequestRegistration
  """

  @type t :: %__MODULE__{
          request_id: String.t(),
          was_already_handled: boolean,
          was_already_present: boolean
        }

  defstruct [:request_id, :was_already_handled, :was_already_present]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [request_id: :string, was_already_handled: :boolean, was_already_present: :boolean]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      request_id: "requestId",
      was_already_handled: "wasAlreadyHandled",
      was_already_present: "wasAlreadyPresent"
    ]
  end
end
