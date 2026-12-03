defmodule ApifyClient.Schemas.TaskPublicConfig do
  @moduledoc """
  Provides struct and type for a Schemas.TaskPublicConfig
  """

  @type t :: %__MODULE__{
          categorization: String.t() | nil,
          dataset_name: String.t() | nil,
          dataset_view: String.t() | nil,
          faq: [map] | nil,
          highlighted_fields: [String.t()] | nil,
          input_schema_fields: [String.t()] | nil,
          published_at: DateTime.t() | nil,
          seo_description: String.t() | nil,
          seo_title: String.t() | nil
        }

  defstruct [
    :categorization,
    :dataset_name,
    :dataset_view,
    :faq,
    :highlighted_fields,
    :input_schema_fields,
    :published_at,
    :seo_description,
    :seo_title
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      categorization: {:union, [:string, :null]},
      dataset_name: {:union, [:string, :null]},
      dataset_view: {:union, [:string, :null]},
      faq: {:union, [[:map], :null]},
      highlighted_fields: {:union, [[:string], :null]},
      input_schema_fields: {:union, [[:string], :null]},
      published_at: {:union, [{:string, "date-time"}, :null]},
      seo_description: {:union, [:string, :null]},
      seo_title: {:union, [:string, :null]}
    ]
  end

  @doc false
  @spec __json_names__(atom) :: keyword(String.t())
  def __json_names__(type \\ :t)

  def __json_names__(:t) do
    [
      categorization: "categorization",
      dataset_name: "datasetName",
      dataset_view: "datasetView",
      faq: "faq",
      highlighted_fields: "highlightedFields",
      input_schema_fields: "inputSchemaFields",
      published_at: "publishedAt",
      seo_description: "seoDescription",
      seo_title: "seoTitle"
    ]
  end
end
