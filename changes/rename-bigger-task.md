---
bump: patch
title: Rename a bigger task, and change its description
public: A bigger task's Settings panel (on its own page) now has its Name and Description, so you can rename it or change what it's about. Before, a bigger task's name couldn't be changed anywhere.
---
Oscar: "i am not able to edit the name of tasks" (Protopia, a project's page). `ProjectDetailClient` (M07): the project
Settings panel saved status, deadline, circle, subcircle and "open for offers", never `title` or `description`, and no
other screen changed them. It now has Name (required, up to 300 characters) and Description, saved with the rest, by the
same people (`projectEditBlock`; the database checks again). Checked on RTRN as a circle lead in a rolled-back
transaction: the update is allowed. No migration.
