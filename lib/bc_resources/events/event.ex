defmodule BcResources.Events.Event do
  @moduledoc """
  A single area breast-cancer-related event.

  `:date` and `:end_date` are `Date` structs (`:end_date` may be `nil`).
  """

  @enforce_keys [:title, :date]
  defstruct [
    :title,
    :date,
    :end_date,
    :time,
    :location,
    :description,
    :url,
    :contact
  ]

  @type t :: %__MODULE__{
          title: String.t(),
          date: Date.t(),
          end_date: Date.t() | nil,
          time: String.t() | nil,
          location: String.t() | nil,
          description: String.t() | nil,
          url: String.t() | nil,
          contact: String.t() | nil
        }
end
