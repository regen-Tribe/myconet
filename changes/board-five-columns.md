---
bump: patch
title: The board shows five columns, and scrolls sideways for the rest
public: On a computer, the Operations board shows five columns at a time, wider and easier to read. Scroll sideways (trackpad, shift + mouse wheel, or the scroll bar) to reach the others; it settles on whole columns. Phones still show one column at a time.
---
Oscar: "on the operations board, lets be able to see 5 collumns. and scroll left or right to see the other collumns".
The board fitted every column (Later, Ideas, To do, In progress, Review, Paused, Done) into the page width. `ops-v4.css`
(M07), computers only: each column is a fifth of the board (never under 150px), the rest scroll sideways with
`scroll-snap` to whole columns. Phones keep one column at a time. No migration.
