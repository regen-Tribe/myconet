---
bump: patch
title: "The biggest files, in parts"
public: Nothing changes on screen. The Blueprint, Edit profile and the task board are now built from smaller parts, so they're easier to work on.
---
Protopia's cleanup plan, item 11: the very large files split into parts, code moved unchanged (each part's lines are
the original's, plus the imports and `export` it needs). Nothing on screen changes.

- **Blueprint** (`m04-blueprint/BlueprintClient.tsx`, 2,250 lines → 460): `WizardViews.tsx` (Welcome, step, gate,
  Dashboard), `WizardFields.tsx` (a step's inputs), `WizardCharts.tsx` (pillar bars, radar, spiral),
  `ImportModal.tsx` (fill from a document or website), `ProjectDocument.tsx` (the Blueprint as one document).
- **Edit profile** (`app/profile/edit/page.tsx`, 1,355 lines) moves into its module like the other routes: the page
  re-exports `m01-network/ProfileWizard.tsx`, with `ProfileFormParts.tsx` (its small inputs) and `lib/profile-form.ts`
  (tabs, choices, form shape). The wizard itself is one component of about 1,000 lines; splitting it further means
  changing code, not moving it.
- **Task board** (`m07-ops/OpsClient.tsx`): its cards move to `BoardCards.tsx`.
- **`/changelog`**: the page keeps the release notes list (`ENTRIES`, which the release writes) and shows it with
  `ChangelogView.tsx`.

No migration.
