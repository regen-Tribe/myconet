---
bump: patch
title: "Old look cleanup, part 3: Blueprint and About"
public: Behind the scenes: the Blueprint and the About page keep only the current look. Nothing changes on screen.
---
Sonia (6 Dec): v4 + design review is the only look, one module per release (Protopia's cleanup plan, item 3). Both
communities run `"design": "v4"` with `"designReview": true`, so nothing changes on screen.

- **M04 Circles step** (`CirclesStep.tsx`): the old emoji picker and emoji in place of a circle's seal are gone; the
  seal picker shows whenever the `icon` column exists. The `emoji` column is still saved, untouched.
- **About** (`AboutV4.tsx`): the instance description, the values signing for explorers, Create account for visitors
  and the review's icons are now always on.

No migration. Splitting `BlueprintClient.tsx` (2,249 lines) is left for its own release, so this one stays easy to check.
