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
end
