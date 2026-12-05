---
bump: patch
title: Sign-in always lands on the portal, and the server's own calls stay with the server
public: After signing in you always land on a page of the portal, and the portal now tells browsers not to show it inside another site.
---
From the 3 Dec code review (Oscar and Sonia agreed its first step as one release).

- **Sign-in:** `auth/callback` sends people only to a path on this site (`safePath`, `core/lib/secret.ts`).
- **Headers** on every page, API answer and static file (`web/next.config.ts`, `web/public/_headers`):
  `Content-Security-Policy: frame-ancestors 'self'`, `X-Content-Type-Options`, `Referrer-Policy`,
  `Strict-Transport-Security`, `Permissions-Policy`. A community that shows the portal in a frame on its own website
  has to add that site to `frame-ancestors`.
- **Server-only database functions:** the assistant's counter and log, the sign-in email log, and the calendar sync and
  push functions are called with the service client (`api/assistant`, `api/auth/forgot`, `api/calendar-push`,
  `m14-events/lib/feed-sync.ts`, `google-push.ts`), and the migration closes them to everyone else. "Sync now" still
  checks for an admin in its route. Three trigger functions can no longer be called by hand.
- **Ask / Do:** `api/agent/do` asks for a joining member, like `api/agent/plan`.
- **Secrets** on six webhook and timed routes are compared with `sameSecret` (`core/lib/secret.ts`).

**Migration:** `20270122000000_server_only_functions.sql` (safe to run again). Deploy the code first or right after:
between the two, the previous code can't log assistant questions or sync calendars. Needs `SUPABASE_SERVICE_ROLE_KEY`
on the Worker (already there wherever the assistant's Do, meetings or stays run). Proven on a local database:
`supabase/tests/server-only-functions-boundary.sql` (37 checks).
