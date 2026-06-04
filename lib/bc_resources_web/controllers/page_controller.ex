defmodule BcResourcesWeb.PageController do
  use BcResourcesWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
