---
bump: patch
title: Getting around the stays CRM
public:
  - Signing in from a link to a stay (or People, or Bookings) takes you back to that page, not to Home.
  - A stay's page has a way back to People.
  - Circle leads who don't run hosting no longer see People and Bookings in the menu, which only locked them out.
  - "X asked to book" opens Tools & spaces for a tool or space request, not Rooms.
  - On a phone, a dot on Menu says something waits for you there.
---
Release 4 of 4 from the 9 Dec stays CRM review: getting around.

- `app/auth/login/page.tsx`: `afterSignIn()` follows `?next=` (or the middleware's `?redirectTo=`) when it's a path on
  this site, else Home. `requireStaysTeam(here)` sends the page asked for (`/admin/stays/<id>`, `/admin/people`,
  `/admin/bookings`, `/admin/stays/new`).
- Menu (`core/lib/menu-server.ts`, `MenuV4.tsx`): `counts.staysTeam` (from `lib/review-count.ts`: an admin or the
  hospitality lead); with Stays on, People and Bookings show only to them. The booking-request next step reads the
  oldest request's item category and opens `/admin/bookings/tools` for tools and spaces.
- `TabBarV4.tsx` / `AppShell.tsx`: a dot on Menu when People, Bookings or Applications has something waiting.
- `StayPage.tsx`: "← People" above the title.

No migration. Not done: circle leads without hosting still have no screen to approve requests for their own tools and
spaces (they never had one with Stays on); Bookings' badge still opens the Calendar rather than a requests list.
