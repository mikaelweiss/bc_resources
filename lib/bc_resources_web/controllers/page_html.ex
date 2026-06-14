defmodule BcResourcesWeb.PageHTML do
  @moduledoc """
  This module contains pages rendered by PageController.

  See the `page_html` directory for all templates available.
  """
  use BcResourcesWeb, :html

  embed_templates "page_html/*"

  @months {"January", "February", "March", "April", "May", "June", "July", "August", "September",
           "October", "November", "December"}

  @doc """
  Formats an event date as a human-readable string, e.g. "June 26, 2026".

  When `end_date` is present, renders a range like "June 26 – June 28, 2026".
  """
  def format_event_date(%Date{} = date, nil), do: format_full_date(date)

  def format_event_date(%Date{} = date, %Date{} = end_date) do
    if date.year == end_date.year do
      "#{format_month_day(date)} – #{format_full_date(end_date)}"
    else
      "#{format_full_date(date)} – #{format_full_date(end_date)}"
    end
  end

  defp format_full_date(%Date{} = date) do
    "#{format_month_day(date)}, #{date.year}"
  end

  defp format_month_day(%Date{} = date) do
    "#{elem(@months, date.month - 1)} #{date.day}"
  end
end
