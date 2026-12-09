---
bump: patch
title: The stays pipeline no longer loses no-shows, leads or unpaid arrivals
public:
  - A guest nobody confirmed as arrived is no longer moved to Departed by itself: they stay under "arrivals to confirm".
  - An approved guest who arrives before paying can be confirmed as arrived.
  - A lead can be given a room and dates, so Approve works for leads.
  - Companions no longer get their own actions or double counts in People; the booker's row carries the stay.
  - "Answer: <dates>" no longer stays on cancelled or departed stays, and people who never came don't show "Left".
---
Release 2 of 4 from the 9 Dec stays CRM review.

- `api/stays/daily`: the On site → Departed move skips stays with `arrived_at` null; they stay in the morning
  summary's "arrivals to confirm".
- Approved with the arrival day reached: Confirm arrival on the stay page, People's next action and More
  (`stay_arrived` already accepts Approved).
- `StayPage.tsx` RoomEditor shows for `lead` (Approve asked for a room and dates and the editor was hidden).
- `admin/contacts-server.ts`: `new` / `missing` / `deposit` needs only on the booker's row; `lead` in `OPEN` (a lead's
  late next step now counts in Needs action), kept out of the link reminder; "To be paid" empty on cancelled and
  declined stays. `admin/next-action.ts`: a companion's row is Open or its next step; "Answer" only while the stay
  can still change dates (`CAN_ASK_DATES`).
- `admin/SheetTable.tsx`: "Left" only for Departed; past dates on a stay that never came read "Dates passed"; a
  stay that isn't On site reads "Until <date>", not "Leaves".

No migration.
