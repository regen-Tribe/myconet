---
bump: patch
title: Meetings waiting for a lead stay with the leads; a stay link leaves a used account alone
public:
  - A meeting waiting for a lead is seen by the leads and the person who added it, and by everyone else once it's placed.
  - The account step on a stay's private link only sets a password on an account nobody has signed in to yet.
---
Sonia, from the 28 Nov code review. Two fixes, both core.

- **Meetings waiting for a lead** (`needs_review`: a Fireflies meeting before the assistant places it, or one it
  couldn't place) were readable by everyone who reads Meetings (joining and above). Now only circle leads, project
  leads, admins (the people who decide it, as `canManage` on the meeting page) and the person who added it; everyone
  else sees it once it's placed. Restrictive RLS on top of the existing rules. **Migration
  `20270123000000_meetings_waiting_for_leads.sql`** (apply with the release).
- **The private link's account step** (`/api/stays/link/[token]/account`): an account someone has signed in to is
  treated as theirs, placeholder or not, so the step says Sign in instead of choosing a password. No migration.
