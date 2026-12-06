---
bump: minor
title: "One date format, and shared helpers"
public:
  - Dates read the same on every page and in emails, day first: "5 Dec", "Fri 5 Dec", "5 Dec 2026" when the year matters.
  - Times use the 24-hour clock ("14:30"), and a week or a stay reads "5–12 Dec 2026".
  - A deadline no longer shows as the day before for people west of the community.
---
Sonia (6 Dec): one date format everywhere, day first, short, en-GB (Protopia's cleanup plan, item 9; decision #155,
Oscar: "date is fine"). Pages mixed "Dec 5" and "5 Dec", "6:00 PM" and "18:00", and the browser and the
server wrote some dates differently ("Sept" or "Sep", a comma or none).

- **`core/lib/format.ts`**: `fmtDate(value, style, { timeZone, yearIfOther, empty })` and `fmtDateRange(from, to)` build
  every date from its parts, so it reads the same on the server and in every browser (no hydration mismatch). A
  date-only value ("2026-12-05") is that calendar day wherever the code runs. Styles: `day` "5 Dec", `weekday`
  "Fri 5 Dec", `year` "5 Dec 2026", `long` "Friday 5 December", `monthLongYear` "December 2026", `time` "14:30",
  `dayTime` "5 Dec, 14:30" and the rest listed in `DateStyle`. Also here now: `plural(n, one, many?)`, `initials(name)`
  and `esc(text)`, which several modules each had their own copy of.
- **Every page and email** uses them: about 90 date calls in 50 files (Dashboard, Members, Operations, Calendar,
  Bookings, Meetings and their emails, Circles, Governance, Agreements, Join, Stays and its emails and agreements,
  search, the bell, Admin), the local `plural` / `esc` / `initials` copies, and 22 hand-written plurals.
  `formatDeadline` stays as "5 Dec 2026" or "No deadline".
- **Tests**: `core/lib/format.test.ts` (`npm test`, Node's own runner, no new dependency), run in CI by the Lint
  workflow (now on Node 24). `tsconfig.json` allows the test's `.ts` import (`allowImportingTsExtensions`; the project
  never emits).
- **Lint**: `toLocaleDateString` / `toLocaleTimeString` are an error outside `format.ts`, so the format stays one.

- **`web/next-env.d.ts`** has the line Next.js 16.5 writes on every build (`root-params.d.ts`), so a community's
  `npm run deploy` no longer stops on "uncommitted changes" after its first build (Oscar's heads-up, 6 Dec).

No migration. The meeting names' "17.11.2026" (`dottedDate`) and the dates computed for the meeting agent stay as
they are: they're names and data, not dates on a screen.
