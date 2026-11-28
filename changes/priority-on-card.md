---
bump: minor
title: Change a task's priority right on its card
public: If you can edit a task, its card on the board (and on a bigger task's page) has a priority menu: No priority, Low, Medium or High. Pick one and it saves straight away, without opening the task.
---
Oscar: "we should be able to edit the prioity dircetly on the task card as a drop down". `PriorityPicker` (M07,
`Priority.tsx`): for those who may edit the task (the card's `canMove` on the board, `canManage` on a project's page), a
select dressed as the priority badge, saved at once to `deliverables.priority` (the database checks who may; a draft is
confirmed, `edit_confirms_draft`); clicks and drags on it don't open or move the card. Others still see the badge. High
keeps the `.prio-high` look (filled badge, tinted card). No migration.
