---
bump: patch
title: Arrived can be undone, and the on-site numbers explain themselves
public:
  - After Arrived in Bookings › Arriving & leaving, Undo shows for a few seconds; later, the stay page's More has "Not arrived yet", which puts back the status it had.
  - Arriving & leaving's tab counts each person once; someone who comes and goes within the week says so in both lists.
  - People says why the dashboard's "On site now" differs from the On site chip (it counts by dates), naming who makes the difference.
  - Beds sort 1, 2 … 10 on Manage places' Map too, and on a phone the assistant button no longer covers the last leaver, nor the More menu the screen's edge.
---
From the re-test of v4.160.0 (booking flow and CRM test pass, 29 Nov).

- **Arrived** (`ComingGoingList.tsx`) was one tap on a phone with no quick way back. Now an
  **Undo** toast shows for 8 seconds (back to the status it had, only if the stay is still On site), and the stay
  page's More names the way back **Not arrived yet (back to …)**: the status before On site from the stay's log (Ready to arrive
  if the log doesn't say). Both moves are logged by the stage trigger. Arrived shows for admins only: the database
  lets only them move a booked stay (`private.stays_guard`).
- **Arriving & leaving's tab** said 8 while the lists said 4 + 5: one person arrives and leaves within the week. The
  tab counts people once (`comingGoingCount`, companions included, as the list headings), both rows of such a person
  carry "Leaves Fri 4 Dec" / "Arrives Mon 30 Nov", and a line under the lists says why the tab is smaller.
- **On site now 11 against People's On site 9**: the dashboard (`private.on_site_now`) counts by dates (a booked
  stay whose nights cover today, companions too, plus the team's "Marked on site"); People's chip counts stays whose
  status is On site. Here: one guest arriving today not marked arrived yet, and one person marked on site whose stay
  starts tomorrow. People now says so under its status chips, naming them (`onSiteByDates` in `status-ui.ts`), and
  also who is On site but no longer counted by dates (last night passed, marked away).
- Manage places › **Map** (and the old list) sorts names numerically.
- Phones: room under Arriving & leaving for the floating assistant button; the stay page's More menu spans the
  actions row instead of running off the screen's edge.

Decision #138. No migration.
