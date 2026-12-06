---
bump: patch
title: "Old look cleanup, part 4: Bookings and Governance"
public: Behind the scenes: Bookings and Governance keep only the current look. Nothing changes on screen.
---
Sonia (6 Dec): v4 + design review is the only look, one module per release (Protopia's cleanup plan, item 4). Both
communities run `"design": "v4"` with `"designReview": true`, so nothing changes on screen.

- **M15 Bookings** (`BookingsClient.tsx`, `BookingsV4.tsx`, `ItemModal.tsx`, `ItemFormModal.tsx`): the old page, the
  old item window and the old item form are gone, with their styles and `BookingRow`. What the design review chose is
  now always on: the Places page for everyone but admins, readable tag names, "Book … from Places".
- **M09 Governance** (`GovernanceClient.tsx`): the old two-pane page, the old proposal list, the old check tiles and
  pills, `StatusPill`, `VoteButton`, `timeLeft` and the old "Members vote" note are gone. The review's Voting ·
  Decided tabs, the check names in LEXICON.md's words and Decline (not Reject) are always on.

No migration. About 1,500 lines removed.
