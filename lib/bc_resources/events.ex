defmodule BcResources.Events do
  @moduledoc """
  Area breast-cancer-related events, read from `priv/data/events.json`.

  The file is loaded and parsed at compile time, so editing it triggers a
  recompile in development and the data ships in the release. The
  upcoming/past split is computed at call time against the current date.
  """

  alias BcResources.Events.Event

  path = Path.join([__DIR__, "..", "..", "priv", "data", "events.json"])
  @external_resource path

  parse_date = fn value, title ->
    case value do
      string when is_binary(string) ->
        case Date.from_iso8601(string) do
          {:ok, date} ->
            date

          {:error, _} ->
            raise ~s(events.json: event "#{title}" has an invalid date: #{inspect(value)})
        end

      _ ->
        raise ~s(events.json: event "#{title}" is missing a date)
    end
  end

  parse_event = fn attrs ->
    title = attrs["title"]

    if !is_binary(title) or String.trim(title) == "" do
      raise "events.json: an event is missing a title: #{inspect(attrs)}"
    end

    end_date =
      case attrs["end_date"] do
        nil -> nil
        value -> parse_date.(value, title)
      end

    %Event{
      title: title,
      date: parse_date.(attrs["date"], title),
      end_date: end_date,
      time: attrs["time"],
      location: attrs["location"],
      description: attrs["description"],
      url: attrs["url"],
      contact: attrs["contact"]
    }
  end

  @events path
          |> File.read!()
          |> Jason.decode!()
          |> Enum.map(parse_event)

  @doc """
  All events as `%Event{}` structs, in authored order.
  """
  @spec all() :: [Event.t()]
  def all, do: @events

  @doc """
  Events whose `date` is `today` or later, sorted ascending by date.
  """
  @spec upcoming(Date.t()) :: [Event.t()]
  def upcoming(today \\ Date.utc_today()) do
    @events
    |> Enum.filter(fn event -> Date.compare(event.date, today) != :lt end)
    |> Enum.sort_by(& &1.date, Date)
  end

  @doc """
  Events whose `date` is before `today`, sorted descending by date.
  """
  @spec past(Date.t()) :: [Event.t()]
  def past(today \\ Date.utc_today()) do
    @events
    |> Enum.filter(fn event -> Date.compare(event.date, today) == :lt end)
    |> Enum.sort_by(& &1.date, {:desc, Date})
  end
end
