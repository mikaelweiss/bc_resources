defmodule BcResourcesWeb.PageController do
  use BcResourcesWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end

  def resources(conn, _params) do
    conn
    |> assign(:page_title, "Resources")
    |> render(:resources)
  end

  def events(conn, _params) do
    conn
    |> assign(:page_title, "Events")
    |> assign(:upcoming, BcResources.Events.upcoming())
    |> assign(:past, BcResources.Events.past())
    |> render(:events)
  end
end
