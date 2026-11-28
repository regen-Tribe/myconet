---
bump: patch
title: Idea subtasks show as tasks on a task's page
public: On a bigger task's page, a subtask in the Ideas column now shows as a subtask you can open, not as an empty "Community member · Offers · Wants" card.
---
Oscar found an empty "Community member · Offers: · Wants:" card in the Ideas column of a project's page (Protopia,
"Water-system improvements and testing"). The column holds offers to help (`collaboration_agreements`) and, since
v4.122.0, subtasks with status `pending` (Ideas), but it drew every card as an offer. `ProjectDetailClient` (M07): offers
draw as offer cards, Idea subtasks as subtask cards (open, drag, watch, as in the other columns). No migration.
