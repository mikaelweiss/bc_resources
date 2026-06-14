defmodule BcResourcesWeb.PageControllerTest do
  use BcResourcesWeb.ConnCase

  test "GET /", %{conn: conn} do
    conn = get(conn, ~p"/")
    html = html_response(conn, 200)

    assert html =~ ~s(href="/resources#understanding")
    assert html =~ ~s(href="/resources#screening")
    assert html =~ ~s(href="/resources#support")
    assert html =~ ~s(href="/resources#treatment")
    assert html =~ ~s(href="/resources#caregivers")
    assert html =~ ~s(href="/resources#financial")

    assert html =~ "1-800-227-2345"

    topic_grid =
      html
      |> LazyHTML.from_fragment()
      |> LazyHTML.filter(".grid a")

    refute Enum.any?(LazyHTML.attribute(topic_grid, "href"), &(&1 == "#"))
  end

  test "GET / renders a nav link to /resources", %{conn: conn} do
    conn = get(conn, ~p"/")
    assert html_response(conn, 200) =~ ~s(href="/resources")
  end

  test "GET /resources", %{conn: conn} do
    conn = get(conn, ~p"/resources")
    html = html_response(conn, 200)

    assert html =~ ~s(id="screening")
    assert html =~ ~s(id="treatment")
    assert html =~ "Teton Cancer Institute — Rexburg"
    assert html =~ "tel:"
  end

  test "GET /events", %{conn: conn} do
    conn = get(conn, ~p"/events")
    html = html_response(conn, 200)

    assert html =~ "Upcoming events"
    assert html =~ "Past events"
  end

  test "GET /events renders a nav link to /events", %{conn: conn} do
    conn = get(conn, ~p"/events")
    assert html_response(conn, 200) =~ ~s(href="/events")
  end
end
