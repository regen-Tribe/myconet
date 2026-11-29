---
bump: minor
title: "Stays: work-trade under the full hours lowers the price; the stay page fits a 1024-wide screen"
public:
  - "Stays (communities that turn it on): work-trade under the full hours can take a set amount off the price for every few hours a week, pro rata for shorter stays, in the booking, the stay page and the team's views. A community sets it with stays.food.everyHours and offPerMonth; it's off by default."
  - "Stays: a total the team sets says when VAT is included, and a cancelled stay with nothing paid says so once."
  - "Stays: the stay page fits a 1024-wide screen, phone numbers are grouped for reading, and \"Own job or projects\" is one of the work-trade answers."
---
From the Protopia community repo (Protopia PRs #319 and #321, 29 Nov 2026, Sonia), behind the same switches as
v4.155.0, **off by default**. Protopia's #286 (the next step) stays a Protopia exception and is not here.

- **Work-trade under the full hours (#319):** `lib/work-trade.ts › hoursOff` and `StayPrice.hoursOff`; new keys
  `stays.food.everyHours` and `offPerMonth` (0 = off), passed by `scripts/instance.mjs`. Money (`lib/money.ts`), the
  stay page, People's side panel and grid, and the booking all use it. Decision #146.
- **Migration** `20270121000000_stays_booked_before_on_site.sql`: the room-booking import (`private.stay_from_booking`,
  member tiers only) marks On site imports Booked before too and writes no deal note; existing rows are left alone
  (each community decides in its own migration). Needs `20270119000000`, in core since v4.162.0.
- **Stay page (#321):** fits 1024 wide, grouped phone numbers, "Own job or projects".
