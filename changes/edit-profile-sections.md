---
bump: patch
title: "Edit profile, in sections"
public: Nothing changes on screen. Edit profile is now built from one part per section, so it's easier to work on.
---
Follow-up to item 11 of Protopia's cleanup plan (Sonia: "then tackle these"): Edit profile was still one component of
about 1,000 lines.

- **`m01-network/ProfileSections.tsx`**: one component per section, each given the form and `update` (and only what
  else it uses): `AboutFields`, `LinksFields`, `PlaceField`, `TypesField`, `SkillsFields`, `ValuesFields`,
  `PersonalityFields`, `SignsFields`, `GrowthFields`, `OffersFields`, `RequestsFields`, `TravelFields`, plus the
  `AchievementBanner` and the `CompletionMeter`. Their markup is the old markup, unchanged.
- **`ProfileWizard.tsx`** (1,040 → 505 lines) keeps the state, loading, saving and the eyes, and shows the section
  for the tab you're on.
- **The old look's leftovers** in it are gone: `const V4 = true` and the branches it made unreachable, and three
  `on(…) && false &&` blocks that never showed (an older place, kinds-of-people and skills form, with `TagInput` and
  `USER_TYPES` that only they used).

No migration.
