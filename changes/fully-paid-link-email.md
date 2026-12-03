---
bump: patch
title: "Send the link again" on a fully paid stay sends "You're coming!"
public: For a stay that's fully paid, the team's "Send the link again" now sends the guest the "You're coming!" email with their private link, not the "we got your request" one.
---
Oscar, 3 Dec: Protopia needed to send Jimena's booking email again; her stay is `fully_paid`. The send-link route
(`app/api/stays/admin/[id]/send-link`, M20) sent `toGuest.coming` only for `deposit_paid` and `arriving` (when nothing is
due), and every other open stage fell through to `requestSent` / `waitingList`, so a fully paid stay got "we got your
request". `fully_paid` now takes the same branch (balance if anything is still due, else "You're coming!"). No migration.
