defmodule BcResourcesWeb.Layouts do
  @moduledoc """
  This module holds layouts and related functionality
  used by your application.
  """
  use BcResourcesWeb, :html

  # Embed all files in layouts/* within this module.
  # The default root.html.heex file contains the HTML
  # skeleton of your application, namely HTML headers
  # and other static content.
  embed_templates "layouts/*"

  @doc """
  Renders your app layout.

  This function is typically invoked from every template,
  and it often contains your application menu, sidebar,
  or similar.

  ## Examples

      <Layouts.app flash={@flash}>
        <h1>Content</h1>
      </Layouts.app>

  """
  attr :flash, :map, required: true, doc: "the map of flash messages"

  attr :current_scope, :map,
    default: nil,
    doc: "the current [scope](https://hexdocs.pm/phoenix/scopes.html)"

  attr :current_path, :string,
    default: nil,
    doc: "the current request path, used to highlight the active nav link"

  slot :inner_block, required: true

  def app(assigns) do
    ~H"""
    <div class="isolate flex min-h-dvh flex-col bg-background text-foreground">
      <header class="border-b border-black/5 dark:border-white/10">
        <div class="mx-auto flex h-16 max-w-5xl items-center justify-between gap-4 px-4 sm:px-6 lg:px-8">
          <a href="/" aria-label="Homepage" class="flex items-center gap-2">
            <.icon name="hero-heart-solid" class="size-5 shrink-0 text-primary" />
            <span class="text-sm font-semibold tracking-tight sm:text-base">
              Breast Cancer Resources
            </span>
          </a>
          <div class="flex items-center gap-3 sm:gap-6">
            <nav aria-label="Primary" class="flex items-center gap-3 text-sm sm:gap-5">
              <a
                href="/"
                aria-current={@current_path == "/" && "page"}
                class={[
                  "transition-colors hover:text-foreground",
                  if(@current_path == "/",
                    do: "text-foreground font-medium",
                    else: "text-muted-foreground"
                  )
                ]}
              >
                Home
              </a>
              <a
                href="/resources"
                aria-current={@current_path == "/resources" && "page"}
                class={[
                  "transition-colors hover:text-foreground",
                  if(@current_path == "/resources",
                    do: "text-foreground font-medium",
                    else: "text-muted-foreground"
                  )
                ]}
              >
                Resources
              </a>
              <a
                href="/events"
                aria-current={@current_path == "/events" && "page"}
                class={[
                  "transition-colors hover:text-foreground",
                  if(@current_path == "/events",
                    do: "text-foreground font-medium",
                    else: "text-muted-foreground"
                  )
                ]}
              >
                Events
              </a>
            </nav>
            <.theme_toggle />
          </div>
        </div>
      </header>

      <main class="flex-1">
        {render_slot(@inner_block)}
      </main>

      <footer class="border-t border-black/5 dark:border-white/10">
        <div class="mx-auto flex max-w-5xl flex-col gap-2 px-4 py-10 text-sm text-muted-foreground sm:flex-row sm:items-center sm:justify-between sm:px-6 lg:px-8">
          <p class="text-pretty">
            Community-shared information for the Rexburg area. This site is not medical advice — always talk with your doctor.
          </p>
          <p class="shrink-0">
            In an emergency, call <a
              href="tel:911"
              class="font-medium text-foreground underline underline-offset-2"
            >911</a>.
          </p>
        </div>
      </footer>
    </div>

    <.flash_group flash={@flash} />
    """
  end

  @doc """
  Shows the flash group with standard titles and content.

  ## Examples

      <.flash_group flash={@flash} />
  """
  attr :flash, :map, required: true, doc: "the map of flash messages"
  attr :id, :string, default: "flash-group", doc: "the optional id of flash container"

  def flash_group(assigns) do
    ~H"""
    <div id={@id} aria-live="polite">
      <.flash kind={:info} flash={@flash} />
      <.flash kind={:error} flash={@flash} />

      <.flash
        id="client-error"
        kind={:error}
        title={gettext("We can't find the internet")}
        phx-disconnected={show(".phx-client-error #client-error") |> JS.remove_attribute("hidden")}
        phx-connected={hide("#client-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        {gettext("Attempting to reconnect")}
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>

      <.flash
        id="server-error"
        kind={:error}
        title={gettext("Something went wrong!")}
        phx-disconnected={show(".phx-server-error #server-error") |> JS.remove_attribute("hidden")}
        phx-connected={hide("#server-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        {gettext("Attempting to reconnect")}
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>
    </div>
    """
  end

  @doc """
  Provides dark vs light theme toggle based on themes defined in app.css.

  See <head> in root.html.heex which applies the theme before page load.
  """
  def theme_toggle(assigns) do
    ~H"""
    <div class="relative flex flex-row items-center rounded-full border border-black/10 bg-muted text-foreground dark:border-white/10">
      <div class="absolute left-0 h-full w-1/3 rounded-full bg-background shadow-sm ring-1 ring-black/5 transition-[left] [[data-theme=dark]_&]:left-2/3 [[data-theme=light]_&]:left-1/3 dark:bg-white/15 dark:shadow-none dark:ring-white/10" />

      <button
        class="flex w-1/3 cursor-pointer p-2"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="system"
        aria-label="Use system theme"
      >
        <.icon name="hero-computer-desktop-micro" class="size-4 opacity-75 hover:opacity-100" />
      </button>

      <button
        class="flex w-1/3 cursor-pointer p-2"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="light"
        aria-label="Use light theme"
      >
        <.icon name="hero-sun-micro" class="size-4 opacity-75 hover:opacity-100" />
      </button>

      <button
        class="flex w-1/3 cursor-pointer p-2"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="dark"
        aria-label="Use dark theme"
      >
        <.icon name="hero-moon-micro" class="size-4 opacity-75 hover:opacity-100" />
      </button>
    </div>
    """
  end
end
