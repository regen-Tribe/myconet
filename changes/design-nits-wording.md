---
bump: patch
title: Design review leftovers: one word per idea in Operations, a calmer switch on The space
public:
  - Operations says Watch and Watching everywhere, offers to help read Proposed and Declined, and the assistant is called the assistant.
  - The space's Places · Map · My bookings switch darkens the word on hover, like Members.
  - Older forms' fields have the same soft pale fill as Edit profile.
---
Leftovers from the design review and the one-word pass (core #194), never sent because the ops board PR held
the same files. Words only follow `LEXICON.md`; no new words.

- **Operations** (`m07-ops/DecisionList.tsx`, `TaskModal.tsx`, `ProjectDetailClient.tsx`): "The project manager"
  becomes **the assistant** (its reasons, the Review again hint); "(not on MyCoNet yet)" becomes **(not on the
  portal yet)**; the drafts panel is **Drafts to confirm** with or without the design review ("Nothing left to
  confirm"); Subscribe / Subscribed / "n subscribers" become **Watch / Watching / n watching** in the old look too;
  an offer to help reads **Proposed** (was "Pending review" / "Waiting") and **Declined** (was "Not accepted"), and
  "collaboration" becomes **agreement**; "Open for collaborators" becomes **Open for helpers**, as in the review look.
- **Top bar** (`AppTopBar.tsx`, only seen without the v4 look): the brand reads **{community} · Portal** instead of
  "MyCoNet · {community}", as the v4 menu does.
- **The space** (`m15-bookings/space-review.css`, design review only): the unselected views are the quieter grey of
  Members' switch, and hover darkens the word instead of a fill one shade off the track's (it barely showed).
- **Fields** (`app/v4-review.css`, design review only): the older raw inputs, selects and text areas that the v4
  bridge draws white with a hairline now rest on #135's soft pale fill, with a hairline that darkens on hover; they
  still turn white while you type. Done by re-pointing the bridge's own tokens on those fields, so no `!important`
  is added and each page's own field rules (search pills, Join, Operations, Edit profile) still win.

No migration, no new setting. Screenshots: `design/screenshots/design-nits-2026-12-04/`.
