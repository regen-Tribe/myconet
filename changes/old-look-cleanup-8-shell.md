---
bump: patch
title: "Old look cleanup, part 8: the shared shell, and the old look's switches"
public: Behind the scenes: the menu, top bar, sign-in pages, Join and the shared parts keep only the current look, and the switch for the old look is gone. Nothing changes on screen.
---
Sonia (6 Dec): v4 + design review is the only look (Protopia's cleanup plan, item 8, the last of the old-look
releases). Both communities run `"design": "v4"` with `"designReview": true`, so nothing changes on screen.

- **One menu**: the old sidebar `AppSideNav.tsx` (and its lists `CLUBHOUSE` / `MEMBER_MODULES` in `core/lib/nav.ts`)
  is deleted; `AppShell` always shows the v4 menu and phone tab bar. The address redirects in `next.config.ts` are the
  v4 ones for everyone (`/blueprint` → `/about`, `/stays`, `/bookings`, `/resources` and `/accommodation` → `/amenities`).
- **The shell and shared parts** (`core/components/shell/*`, `core/components/v4/*`, `SpaceTabs.tsx`) and **`core/lib`**
  (`nav.ts`, `menu-server.ts`, `join-path.ts`, `circles.ts`, `module-label.ts`): every `DESIGN`, `DESIGN_REVIEW` and
  `rv()` choice takes the review's side.
- **Pages in `app/`**: `layout.tsx` (always `data-design="v4" data-review`), sign in, sign up, reset password, the
  auth callback, Join, About, Edit profile, Calendar and `/design`.
- **`DESIGN` and `DESIGN_REVIEW` are gone** from `core/lib/instance.ts`. `scripts/instance.mjs` no longer reads
  `"design"` and `"designReview"` from `instance/config.jsonc` (a community may leave them in; they do nothing), and
  the switches that needed them (`joinAtOnce`, `memberTiers`, `nextStepMine`, `hostingQuestions`,
  `sectionVisibility`) no longer check for them.
- **Join**: the old multi-view page `m05-join/JoinClient.tsx` (about 640 lines: guest journey, role roadmap, buddy
  step) is deleted; it hadn't been shown since the design review. `/join` no longer loads buddies, contributions or
  own projects it never showed. The module README describes the flow as it is.
- **Docs**: `DESIGN-SYSTEM.md` (the design review is the only look), `design/decisions.md` (a new entry replaces #9
  and #18), `instance.example/config.jsonc` (no `"design"` / `"designReview"`), `core/README.md`.

The CSS still scopes its rules under `html[data-design="v4"]` and `html[data-review]`; the layout always sets both, so
they apply everywhere. Made with the cleanup codemod and read through. No migration.
