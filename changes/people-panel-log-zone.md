---
bump: patch
title: People's side panel shows log times in the community's time zone
public:
  - In People, the side panel's log shows the same times as the stay page (the community's time zone, not your device's).
  - People's cards on a phone show phone numbers grouped, like the grid and the stay page.
---
Found in the signed-in live check on Protopia (4 Dec). Two display fixes in Stays (M20), no migration:
- `admin/PersonPanel.tsx › logWhen`: the side panel's Log printed times in the browser's own zone (13:00 in Europe for
  what the stay page's Log showed as 06:00 in Costa Rica). It now uses `COMMUNITY_TZ` and a 24-hour clock, like
  `lib/show.ts › when` on the stay page. It also keeps the server and the browser drawing the same time (React #418).
- `admin/ContactsTable.tsx`: the Cards view (a phone's default) showed the phone number as stored ("+50660001234");
  it now goes through `showPhone`, as the grid, the side panel and the stay page do.
