defmodule BcResources.EventsTest do
  use ExUnit.Case, async: true

  alias BcResources.Events
  alias BcResources.Events.Event

  describe "all/0" do
    test "returns %Event{} structs whose :date is a Date" do
      events = Events.all()

      assert length(events) > 0

      for %Event{} = event <- events do
        assert %Date{} = event.date
      end
    end

    test "includes the Whoopee Days rodeo event" do
      titles = Enum.map(Events.all(), & &1.title)
      assert "Cancer Awareness Night — Whoopee Days Rodeo" in titles
    end
  end

  describe "upcoming/1" do
    test "returns events on or after the reference date, sorted ascending" do
      upcoming = Events.upcoming(~D[2026-06-01])

      assert length(upcoming) == 2

      dates = Enum.map(upcoming, & &1.date)
      assert dates == Enum.sort(dates, Date)
      assert Enum.at(dates, 0) == ~D[2026-06-26]
      assert Enum.at(dates, 1) == ~D[2026-10-07]

      for event <- upcoming do
        assert Date.compare(event.date, ~D[2026-06-01]) != :lt
      end
    end

    test "returns [] when every event is in the past" do
      assert Events.upcoming(~D[2027-01-01]) == []
    end

    test "classifies an event whose date equals the reference date as upcoming" do
      upcoming = Events.upcoming(~D[2026-06-26])
      assert Enum.any?(upcoming, fn event -> event.date == ~D[2026-06-26] end)
    end
  end

  describe "past/1" do
    test "returns [] when every event is in the future" do
      assert Events.past(~D[2026-06-01]) == []
    end

    test "returns events before the reference date, sorted descending" do
      past = Events.past(~D[2027-01-01])

      assert length(past) == 2

      dates = Enum.map(past, & &1.date)
      assert dates == Enum.sort(dates, {:desc, Date})
      assert Enum.at(dates, 0) == ~D[2026-10-07]
      assert Enum.at(dates, 1) == ~D[2026-06-26]

      for event <- past do
        assert Date.compare(event.date, ~D[2027-01-01]) == :lt
      end
    end
  end
end
