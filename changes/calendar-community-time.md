---
bump: patch
title: The calendar shows the community's time, wherever you are
public: The calendar shows every time on the community's own clock, so 18:00 dinner reads 18:00 from anywhere. If your clock differs, the page says whose time it is.
---
Sonia: "make it costa rica time" (2026-12-07). Seen from Europe, the 18:00 dinner in Costa Rica showed at 01:00 the next day:
the calendar did all its day and hour math on the viewer's own clock. Now `m14-events/lib/calendar.ts` reads every
event on the community's clock (`timeZone` in the community config, `NEXT_PUBLIC_COMMUNITY_TIME_ZONE`): `wall()` turns
an instant into community wall-clock time, `fromWall()` turns a typed time back. Used by the agenda, week, month and list
views, "now" and "today", the event form, editing an event's time, Add from a photo, board tasks on the calendar, and
the linked events lists. A viewer whose clock differs sees "Times are Costa Rica time." under the title. One gap: an
event in the hour a viewer's own clock skips (their spring-forward night) reads an hour later for them. No migration.
