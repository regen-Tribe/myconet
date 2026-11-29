---
bump: patch
title: Agreements' filters use the same words as the cards
public: On Agreements' admin page the filters read Proposed and Declined, the same words as each agreement's status, and the chosen filter is dark again so you can read it.
---
Found while checking v4.158.1 (#194, one word per idea) live: the cards on Agreements' admin page said Proposed and
Declined, but the filter tabs above them still read "Pending" and "Rejected" (built from the database values).
The tabs and the empty message now take their words from the same status list (`STATUS_META` in
`m06-agreements/AgreementsAdminClient.tsx`), as LEXICON's **agreement** and **Accept / Decline** rows say. The chosen tab was white text on white: v4's rule that paints
every button bordered with `var(--rule)` as a surface (`globals.css`, `!important`) also caught it, so the chosen tab now
has a dark border of its own. No migration.
