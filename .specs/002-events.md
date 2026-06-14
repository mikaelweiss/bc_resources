# [002] Events page sourced from a static file

## Objective
Add an `/events` page that lists area breast-cancer-related events, split into upcoming (soonest first) and past (most recent first), with friendly empty states. Events are read from an editable JSON file in the repo so the site owner can add events without touching application code. Add an "Events" navigation link.

## Context
This builds on the resources work, which already added the `/resources` route, the header navigation (Home, Resources) with a `current_path` attr on `Layouts.app/1`, and the `resources/2` controller action.

- Navigation lives in `BcResourcesWeb.Layouts.app/1` (`lib/bc_resources_web/components/layouts.ex`). It already has a header `<nav>` with "Home" and "Resources" links and reads `current_path` for active-state styling. This spec adds an "Events" link to that same nav.
- The page controller is `lib/bc_resources_web/controllers/page_controller.ex`; HTML templates are embedded via `lib/bc_resources_web/controllers/page_html.ex`.
- The router browser scope is in `lib/bc_resources_web/router.ex`.
- `Jason` is already a dependency (`mix.exs`) and is the JSON parser to use.
- `AGENTS.md` rule: **never define multiple modules in one file** — the `Event` struct goes in its own file. Use Elixir's built-in `Date` for date handling (no extra date libraries).
- Today's date when authoring: 2026-06-13. Both seed events are in the future relative to this date.
- Design tokens / card pattern: reuse the same semantic Tailwind classes and card style used on the resources and home pages (`bg-card`, `text-muted-foreground`, `ring-black/5 dark:ring-white/10`, etc.) so dark mode works.
- HEEx rules from `AGENTS.md`: `{...}` for attribute/tag-body interpolation, `<%= for ... %>` for comprehensions, `<%= if ... %>` (never `else if`), `<%!-- --%>` comments. For empty states, the "no events" message is a sibling block guarded by `<%= if ... %>`, not a stream-only trick.

### Storage & loading decision
Events are stored in `priv/data/events.json` and loaded **at compile time** via `@external_resource` so that editing the file triggers a recompile in dev and ships in the release for production. The upcoming/past split is computed **at call time** against the current date, so the same compiled data correctly re-partitions as days pass.

### The verified seed events
The free-rodeo-ticket detail for the first event comes from the site owner's local knowledge (it is not in public press coverage), so its description routes people to Madison Health to confirm rather than stating it as a settled fact.

1. Cancer Awareness Night at the Whoopee Days Rodeo — June 26, 2026, 7:00 PM, Madison County Fairgrounds, Rexburg.
2. Brake for Breakfast — annual October breast-cancer-awareness morning at Teton Radiology Madison, Rexburg. The exact 2026 date is not yet published, so the seed uses an approximate October date and the description says so.

## Requirements

1. Create `priv/data/events.json` containing a JSON array of event objects. Each object has keys: `title` (string, required), `date` (string, required, ISO `YYYY-MM-DD`), `end_date` (string or null, ISO date), `time` (string or null), `location` (string or null), `description` (string or null), `url` (string or null), `contact` (string or null). Seed it with exactly these two events:

   ```json
   [
     {
       "title": "Cancer Awareness Night — Whoopee Days Rodeo",
       "date": "2026-06-26",
       "end_date": null,
       "time": "7:00 PM",
       "location": "Madison County Fairgrounds, 460 W 2nd N, Rexburg, ID 83440",
       "description": "Presented by Madison Health as part of the annual Whoopee Days Rodeo. Wear pink to support cancer awareness; the evening includes a raffle and screening information. Madison Health offers free rodeo tickets to people currently going through cancer treatment — contact the Madisonhealth Nurse Navigators to confirm and claim.",
       "url": "https://www.myfairgrounds.com/whoopee-days-rodeo",
       "contact": "Madisonhealth Nurse Navigators · 208-359-9848"
     },
     {
       "title": "Brake for Breakfast",
       "date": "2026-10-07",
       "end_date": null,
       "time": "7:00–9:00 AM",
       "location": "Teton Radiology Madison, 425 E 4th N, Rexburg, ID 83440",
       "description": "The area's largest breast cancer awareness event, held each October during Breast Cancer Awareness Month. Stop by for a free breakfast, information, and a reminder to schedule your annual mammogram. This year's exact date is approximate — confirm the date with Madison Health.",
       "url": "https://madisonhealth.org/",
       "contact": "Madisonhealth · 208-359-6900"
     }
   ]
   ```

2. Create `priv/data/README.md` documenting, for the site owner, how to add an event: the file location, the meaning of each field, that `date`/`end_date` use `YYYY-MM-DD`, which fields are required vs optional, that events automatically move from "Upcoming" to "Past" once their date passes, and that the app must be recompiled/redeployed for changes to appear.

3. Create a `BcResources.Events.Event` struct (own file) with fields `:title`, `:date` (a `Date`), `:end_date` (`Date` or `nil`), `:time`, `:location`, `:description`, `:url`, `:contact`. `@enforce_keys [:title, :date]`.

4. Create `BcResources.Events` that:
   - Reads `priv/data/events.json` at compile time, resolving the path relative to the module file so a clean build always finds it: `path = Path.join([__DIR__, "..", "..", "priv", "data", "events.json"])`, then `@external_resource path` (so editing the JSON triggers a recompile), then read and parse it with `Jason` and build `%Event{}` structs. `date`/`end_date` strings are parsed with `Date.from_iso8601!/1`; a missing/blank `title` or an unparseable `date` fails the build with a clear error message naming the offending event.
   - `all/0` → all events as `%Event{}` structs.
   - `upcoming/1` with signature `upcoming(today \\ Date.utc_today())` → events whose `date` is today or later, sorted ascending by `date`.
   - `past/1` with signature `past(today \\ Date.utc_today())` → events whose `date` is before today, sorted descending by `date`.
   - (An event whose `date` equals `today` counts as upcoming.)

5. Add route `get "/events", PageController, :events` to the browser scope.

6. Add an `events/2` action to `PageController` that assigns `upcoming` and `past` event lists and a page title (e.g. "Events"), and renders the `:events` template.

7. Create `events.html.heex` that wraps content in `<Layouts.app flash={@flash} current_path={@conn.request_path}>` and renders:
   - A page heading ("Events in the area") and a short intro line.
   - An "Upcoming events" section: if there are upcoming events, a list of event cards; otherwise an empty-state message ("No upcoming events right now — check back soon.").
   - A "Past events" section: if there are past events, a list of event cards (visually de-emphasized, e.g. muted); otherwise it renders nothing or a quiet empty note.
   - Each event card shows: `title`; a formatted date (e.g. "June 26, 2026", with the `end_date` shown as a range when present); and, when present, `time`, `location`, `description`, `contact`, and a `url` rendered as a link with `target="_blank"` and `rel="noopener"`. Only render a field's line when that field is non-`nil`.

8. Add an "Events" link (`/events`) to the header `<nav>` in `Layouts.app/1`, consistent with the existing Home/Resources links and the `current_path` active-state behavior.

## Files
- `priv/data/events.json` — Create. The two seed events.
- `priv/data/README.md` — Create. Owner-facing docs for editing events.
- `lib/bc_resources/events/event.ex` — Create. `BcResources.Events.Event` struct.
- `lib/bc_resources/events.ex` — Create. `BcResources.Events` loader + `all/0`, `upcoming/1`, `past/1`.
- `lib/bc_resources_web/router.ex` — Modify. Add the `/events` route.
- `lib/bc_resources_web/controllers/page_controller.ex` — Modify. Add the `events/2` action.
- `lib/bc_resources_web/controllers/page_html/events.html.heex` — Create. The events page.
- `lib/bc_resources_web/components/layouts.ex` — Modify. Add the "Events" nav link.
- `test/bc_resources/events_test.exs` — Create. Tests for the `Events` context.
- `test/bc_resources_web/controllers/page_controller_test.exs` — Modify. Add `/events` page tests.

## Test expectations
- `all/0` returns `%Event{}` structs whose `:date` is a `Date`; the seed list includes one titled "Cancer Awareness Night — Whoopee Days Rodeo".
- `upcoming(~D[2026-06-01])` returns both seed events, sorted ascending by date (June 26 before October 7); every returned event's date is `>= ~D[2026-06-01]`.
- `past(~D[2026-06-01])` returns `[]` for that reference date.
- `upcoming(~D[2027-01-01])` returns `[]`, and `past(~D[2027-01-01])` returns both seed events sorted descending (October 7 before June 26) — confirming the split is driven by the passed date.
- An event whose `date` equals the reference date is classified as upcoming.
- `GET /events` returns 200 and the HTML contains an "Upcoming events" heading and a "Past events" heading.
- The rendered layout contains a nav link to `/events`.

## Boundaries
- Does NOT use a database — events come only from the JSON file.
- Does NOT provide a UI to create, edit, or delete events; the file is edited by hand.
- Does NOT add registration, RSVP, ticketing, or calendar-export features.
- Does NOT add recurring-event logic — each occurrence is its own entry with its own date.
- Does NOT modify the home page, the resources page, or resource data.
- Does NOT state the rodeo's free-ticket offer as guaranteed; the seed description routes people to Madison Health to confirm.
