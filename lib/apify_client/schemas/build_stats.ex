defmodule ApifyClient.Schemas.BuildStats do
  @moduledoc """
  Provides struct and type for a Schemas.BuildStats
  """

  @type t :: %__MODULE__{
          compute_units: number | nil,
          duration_millis: integer | nil,
          image_size_bytes: integer | nil,
          run_time_secs: number | nil
        }

  defstruct [:compute_units, :duration_millis, :image_size_bytes, :run_time_secs]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      compute_units: :number,
      duration_millis: :integer,
      image_size_bytes: {:union, [:integer, :null]},
      run_time_secs: :number
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      compute_units: "computeUnits",
      duration_millis: "durationMillis",
      image_size_bytes: "imageSizeBytes",
      run_time_secs: "runTimeSecs"
    ]
  end
end
