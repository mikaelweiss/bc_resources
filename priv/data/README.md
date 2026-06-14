# Editing events

Events shown on the website's **Events** page come from one file:

    priv/data/events.json

To add, change, or remove an event, edit that file. It is a JSON array (a list
wrapped in `[ ]`), where each event is an object wrapped in `{ }` and separated
from the next by a comma.

## What each field means

| Field         | Required? | What it is                                                                 |
| ------------- | --------- | -------------------------------------------------------------------------- |
| `title`       | Required  | The name of the event.                                                     |
| `date`        | Required  | The day the event starts, written as `YYYY-MM-DD` (e.g. `2026-06-26`).     |
| `end_date`    | Optional  | The last day, as `YYYY-MM-DD`, for multi-day events. Use `null` if it's a single day. |
| `time`        | Optional  | A free-text time, e.g. `"7:00 PM"` or `"7:00–9:00 AM"`. Use `null` if none.|
| `location`    | Optional  | Where it's held, e.g. the venue name and address. Use `null` if none.      |
| `description` | Optional  | A sentence or two about the event. Use `null` if none.                     |
| `url`         | Optional  | A link for more info. Use `null` if none.                                  |
| `contact`     | Optional  | Who to call or email, e.g. `"Madisonhealth · 208-359-6900"`. Use `null` if none. |

Dates (`date` and `end_date`) must be written as `YYYY-MM-DD` — four-digit year,
two-digit month, two-digit day, separated by dashes.

For any optional field you don't have, write `null` (no quotes) rather than
leaving it out.

## Upcoming vs. past

You don't need to move events between sections by hand. An event automatically
shows under **Upcoming events** until its `date` arrives, and moves to
**Past events** the day after. The split is based on the current date each time
the page loads.

## Making changes appear

Editing this file does not change the live site on its own. The application has
to be **recompiled and redeployed** for your edits to show up. After your
changes are deployed, the new event list appears on the Events page.

## Example

```json
[
  {
    "title": "Brake for Breakfast",
    "date": "2026-10-07",
    "end_date": null,
    "time": "7:00–9:00 AM",
    "location": "Teton Radiology Madison, 425 E 4th N, Rexburg, ID 83440",
    "description": "A free breakfast and a reminder to schedule your annual mammogram.",
    "url": "https://madisonhealth.org/",
    "contact": "Madisonhealth · 208-359-6900"
  }
]
```
