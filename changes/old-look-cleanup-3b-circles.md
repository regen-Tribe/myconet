---
bump: patch
title: "Old look cleanup, part 3b: Circles"
public: Behind the scenes: the Circles pages keep only the current look. Nothing changes on screen.
---
Sonia (6 Dec): v4 + design review is the only look, one module per release (Protopia's cleanup plan, item 3, its
m17-org half, after Protopia's Roles & guides reached core in v4.168.0). Both communities run `"design": "v4"` with
`"designReview": true`, so nothing changes on screen.

- **M17 Circles** (`OrgChartClient.tsx`, `CirclesV4.tsx`, `UnitEditModal.tsx`, `app/circles/page.tsx`): the old org
  chart page, the pre-review heads and notes are gone; the review's wording for visitors ("Guides open once you've
  joined…", "Meeting notes open when you join…") is always on.

Made with the cleanup codemod and read through. No migration. About 290 lines removed.
