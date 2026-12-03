defmodule ApifyClient.Schemas.BuildOptions do
  @moduledoc """
  Provides struct and type for a Schemas.BuildOptions
  """

  @type t :: %__MODULE__{
          beta_packages: boolean | nil,
          debug: boolean | nil,
          disk_mbytes: integer | nil,
          memory_mbytes: integer | nil,
          tag: String.t() | nil,
          use_cache: boolean | nil
        }

  defstruct [:beta_packages, :debug, :disk_mbytes, :memory_mbytes, :tag, :use_cache]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      beta_packages: {:union, [:boolean, :null]},
      debug: {:union, [:boolean, :null]},
      disk_mbytes: {:union, [:integer, :null]},
      memory_mbytes: {:union, [:integer, :null]},
      tag: {:union, [:string, :null]},
      use_cache: {:union, [:boolean, :null]}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      beta_packages: "betaPackages",
      debug: "debug",
      disk_mbytes: "diskMbytes",
      memory_mbytes: "memoryMbytes",
      tag: "tag",
      use_cache: "useCache"
    ]
  end
end
