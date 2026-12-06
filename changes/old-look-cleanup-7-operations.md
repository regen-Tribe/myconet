---
bump: patch
title: "Old look cleanup, part 7: Operations"
public: Behind the scenes: Operations (the board, a task's page and the task window) keeps only the current look. Nothing changes on screen.
---
Sonia (6 Dec): v4 + design review is the only look, one module per release (Protopia's cleanup plan, item 7, the
biggest: 100 switches). Both communities run `"design": "v4"` with `"designReview": true`, so nothing changes on screen.

- **M07 Operations** (`OpsClient.tsx`, `ProjectDetailClient.tsx`, `TaskModal.tsx`, `CalendarPicker.tsx`,
  `DraftSwipe.tsx`, `Priority.tsx`): every `DESIGN`, `DESIGN_REVIEW`/`RV` and `rv()` choice now takes the review's side;
  the old board, columns, cards, filters and the old styles passed to `rv()` are gone. The task window's fields use the
  `v4-input pj5-field` class directly.

Made with the cleanup codemod (which now also folds `rv()`) and read through. No migration. About 910 lines removed.
Splitting `OpsClient.tsx` and `BlueprintClient.tsx` comes after the shared shell (cleanup plan).
