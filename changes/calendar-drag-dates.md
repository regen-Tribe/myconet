---
bump: minor
title: Drag a stay's ends on the Bookings calendar; change dates from the side panel
public:
  - On Admin › Bookings, admins can drag either end of a booked stay to change its dates. The room booking moves with it, and Undo puts it back.
  - The side panel that opens when you click a booking (or a person in People) has Change next to the dates.
---
Oz, 7 Dec (Protopia): "make it so we can drag the booked boxes in the calendar view on /bookings longer and shorter
to edit stays". Builds on "Change a paid stay's dates" (`stay_change_dates`, `POST /api/stays/admin/[id]/dates`).

- **`CalendarBoard`** (Admin › Bookings › Calendar): a grip at each end of a booked stay's bar (Approved to On site,
  admins only; not requests or room bookings with no stay). Dragging moves that end a night at a time; the line above
  the grid shows the old and new dates while dragging. Letting go saves through `stay_change_dates`, so the same rules
  apply: the room booking moves with the stay, a room already booked on those nights refuses it (the bar goes back and
  the line says why), and someone on site can't arrive after today. After saving, **Undo** puts the old dates back.
  Clicking a grip opens nothing; clicking the rest of the bar opens the side panel as before.
- Grips show on hover, and always a little on touch screens (`touch-action: none`, so a drag doesn't scroll).
- **Side panel** (`PersonPanel`, opened from a Calendar bar or a People row): Accommodation › Dates has **Change** for
  admins on a booked stay (Oz, 7 Dec: "edit the date from the little side window"): the two days inline, the same route,
  then the panel and the page read the stay again.
- `SheetViews` passes each bar's stage. Styles in `m20-stays/sheets.css`.

No migration (needs `20270125000000_stay_change_dates.sql` from the release before).
