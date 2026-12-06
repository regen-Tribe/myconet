---
bump: patch
title: "Old look cleanup, part 2: Map, Admin and Home"
public: Behind the scenes: the Map, Admin and Home keep only the current look. The old long Home tour (/home?tour=1) is gone; /home takes you to your Dashboard, or to the Welcome when you're signed out.
---
Sonia (6 Dec): v4 + design review is the only look, one module per release (Protopia's cleanup plan, item 2). Both
communities run `"design": "v4"` with `"designReview": true`, so nothing reachable changes, except `/home?tour=1`.

- **Home:** with the design review on, `/` showed the Welcome and `/home` redirected, so the old Home
  (`HomeClient`, the long tour), the old landing page (`app/LandingClient.tsx`) and the calm v4 Home (`HomeV4`)
  could only be reached by typing `/home?tour=1`. All three are removed, with what only they used
  (`AskSection`, `CommunityGlance`, `ModuleOverview`, `ModulePreviews`, `home-v4.css`, `lib/at-a-glance.ts`,
  `lib/module-guide.ts`, `lib/preview-data.ts`). `/home` now only redirects; `app/page.tsx` keeps the Welcome,
  `JOIN_AT_ONCE` and the Dashboard redirect. The module README says what's left.
- **M19 Map** (`MapV4.tsx`, `MapPage.tsx`): the old heading, `SpaceTabs` row and chip filter are gone; a visitor
  always gets the "Sign in to see the map" page (decision #76).
- **Admin** (`UsersAdminClient.tsx`, `AdminTabs.tsx`): the old Users screen is gone (Permissions is the only one);
  the first admin tab is Roles and circles or Permissions, never the old Users.

No migration. `DESIGN` and `DESIGN_REVIEW` themselves stay in `core/lib/instance.ts` until the shared shell's release.
