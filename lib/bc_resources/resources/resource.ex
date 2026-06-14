defmodule BcResources.Resources.Resource do
  @moduledoc """
  A single breast cancer resource.

  `:scope` is one of `:local`, `:regional`, or `:national`.
  """

  @enforce_keys [:category, :name, :description, :scope]
  defstruct [
    :category,
    :name,
    :description,
    :scope,
    :phone,
    :website,
    :address,
    :email,
    :note
  ]

  @type scope :: :local | :regional | :national

  @type t :: %__MODULE__{
          category: String.t(),
          name: String.t(),
          description: String.t(),
          scope: scope(),
          phone: String.t() | nil,
          website: String.t() | nil,
          address: String.t() | nil,
          email: String.t() | nil,
          note: String.t() | nil
        }

  @doc """
  Human-readable label for a `:scope` value.
  """
  @spec scope_label(scope()) :: String.t()
  def scope_label(:local), do: "Local"
  def scope_label(:regional), do: "Regional"
  def scope_label(:national), do: "National"
end
