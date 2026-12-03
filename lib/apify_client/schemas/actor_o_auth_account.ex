defmodule ApifyClient.Schemas.ActorOAuthAccount do
  @moduledoc """
  Provides struct and type for a Schemas.ActorOAuthAccount
  """

  @type t :: %__MODULE__{
          _id: String.t(),
          authorized_at: DateTime.t() | nil,
          connection_id: String.t(),
          created_at: DateTime.t(),
          data: map,
          description: String.t() | nil,
          modified_at: DateTime.t(),
          user_id: String.t()
        }

  defstruct [
    :_id,
    :authorized_at,
    :connection_id,
    :created_at,
    :data,
    :description,
    :modified_at,
    :user_id
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      _id: :string,
      authorized_at: {:union, [{:string, "date-time"}, :null]},
      connection_id: :string,
      created_at: {:string, "date-time"},
      data: :map,
      description: {:union, [:string, :null]},
      modified_at: {:string, "date-time"},
      user_id: :string
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      _id: "_id",
      authorized_at: "authorizedAt",
      connection_id: "connectionId",
      created_at: "createdAt",
      data: "data",
      description: "description",
      modified_at: "modifiedAt",
      user_id: "userId"
    ]
  end
end
