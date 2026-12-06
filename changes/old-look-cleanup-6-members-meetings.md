---
bump: patch
title: "Old look cleanup, part 6: Members and Meetings"
public: Behind the scenes: Members and Meetings keep only the current look, and the Members page asks the database for less. Nothing changes on screen.
---
Sonia (6 Dec): v4 + design review is the only look, one module per release (Protopia's cleanup plan, item 6). Both
communities run `"design": "v4"` with `"designReview": true`, so nothing changes on screen.

- **M01 Members** (`MembersV4.tsx`, `MemberList.tsx`, `PersonCardV4.tsx`, `DiscoverClient.tsx`, `OffersPage.tsx`,
  `SeeksPage.tsx`, `app/members/*`, `app/u/[username]/*`): the old and pre-review heads, tabs and cards are gone.
  `MembersGridV4.tsx` (replaced by `MembersEveryone`, which now holds the `MemberCard` type) is removed. The Members
  page no longer reads your offers and requests or works out a profile checklist and top matches that only the old
  page showed; the layout no longer asks who's signed in.
- **M18 Meetings** (`MeetingsList.tsx`, `MeetingDetail.tsx`, `lib/access.tsx`): the old list, detail parts and tag are
  gone. Access is unchanged: a visitor or explorer gets the locked page, as with the design review on (the old
  redirects to Sign in and the Dashboard are gone).

Made with the cleanup codemod (DESIGN = 'v4', DESIGN_REVIEW = true, fold, prune what ESLint reports unused) and read
through by hand. No migration. About 1,700 lines removed.
