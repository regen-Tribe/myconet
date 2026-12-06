---
bump: patch
title: "Old look cleanup, part 5: Dashboard and Calendar"
public: Behind the scenes: the Dashboard and the Calendar keep only the current look, and the Dashboard loads faster (2 database queries instead of 14). Nothing changes on screen.
---
Sonia (6 Dec): v4 + design review is the only look, one module per release (Protopia's cleanup plan, item 5). Both
communities run `"design": "v4"` with `"designReview": true`, so nothing changes on screen.

- **M00 Dashboard** (`DashboardPage.tsx`, `DashboardV4.tsx`): the old dashboard and its 12 queries are gone; the page
  loads only the Blueprint (the community's name) and the events still to come, and `DashboardV4` loads the rest as
  before. The review's choices are always on (the "Dashboard" heading, seals, About).
- **M14 Calendar** (`EventsClient.tsx`, `CalendarViews.tsx`, `EventDetailModal.tsx`): the old and the pre-review v4
  heads, filters, rows and event window parts are gone; the review's toolbar, cards and Filter are always on.

Done with a codemod that sets `DESIGN = 'v4'` and `DESIGN_REVIEW = true` and folds the branches that can't run
(kept for the next modules). No migration. About 860 lines removed.
