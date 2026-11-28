---
bump: patch
title: High priority stands out on the board
public: Cards marked High priority now stand out on the board and on a task's page, with a warm yellow tint, an outline and a solid "High" badge. In the List they get a tinted row.
---
Oscar: "for cards that are labled high priority plz make it stand out more". High was a small yellow badge (the same as
"late"). Kept in the attention colour — red is Declined only (decision #34): `PriorityBadge` marks High with `.prio-high`;
`ops-v4.css` gives any `.ops-card` holding one a yellow tint and a 1.5px outline (beside a task card's circle bar), fills
the badge in the attention ink, and tints a List row holding one. No migration.
