---
bump: patch
title: "Stays: fixes from the end-to-end test"
public:
  - A last-minute stay's hold and deposit date end on the arrival day at the latest.
  - After paying the rest, a guest sees and gets "You're coming!", not "Almost booked!".
  - The private page shows the place's price, with what work-trade hours take off on the Work-trade line.
---
Sonia, 6 Dec ("Yes, fix them"), after the end-to-end test of the stay journey (Protopia, 4–6 Dec):

- **Private links piled up**: `GET /stay/me` made a new private link each time a page with the Your stay button loaded
  it ahead of a click (Protopia: 332 links in 8 days, 297 never opened). It now answers a prefetch with nothing
  (`app/stay/me/route.ts`).
- **Hold past arrival**: Approve held the room `holdDays` from now, so a stay arriving in 2 days was "held until"
  (and "deposit by") the day after arrival. The hold now ends on the arrival day at the latest; arriving today, at
  23:59 that day in the community's time zone (`api/stays/admin/[id]/confirm`, `endOfDay` / `daysBetween` in
  `lib/show.ts`).
- **"We'll remind you 3 days before"** showed when arrival was closer than that. Closer, Finish booking says
  "before you arrive on 7 Dec" (`book/FinishFlow.tsx`).
- **Paying the rest**: the last screen says "You're coming!" and the guest's email is the new `toGuest.restPaid`
  ("You're coming! Thank you for paying the rest") instead of "Almost booked". "I paid" for the rest now also works on
  a stay that is Ready to arrive (its page showed "Pay the rest", the route refused it).
- **Test stays**: "I paid" on a test account's stay no longer emails the team (`isTestStay`, `admin/test-accounts.ts`;
  the daily job already left them out).
- **Your place**: on an agreed stay with work-trade, the card shows the place's price ($390 for 7 nights) and the
  Work-trade line what the hours take off ($70 off); the Total line still says what they pay
  (`book/StayStatus.tsx`).

No migration, no new setting.
