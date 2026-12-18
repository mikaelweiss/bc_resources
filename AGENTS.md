# BcResources

Phoenix 1.8 site listing verified breast cancer resources and events for Madison County / eastern Idaho. There is no database.

- `mix setup`, then `mix phx.server`. Run `mix precommit` (warnings as errors, unused deps, format, tests) when you finish a change and fix what it reports.
- Resources are defined in source in `lib/bc_resources/resources.ex`. Events come from `priv/data/events.json`, parsed at compile time; a malformed entry raises at compile time.
- Feature specs live in `.specs/`.
- Templates use `<Layouts.app flash={@flash} ...>` and the `<.icon>` / `<.input>` components from `core_components.ex`. Use `Req` for HTTP.
