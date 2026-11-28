---
bump: patch
title: Dropdown arrows stay inside their frame
public: Every dropdown's arrow now sits inside its frame instead of being cut off at the edge.
---
Alban (28 Nov, on the meeting review's Circle and Subcircle pickers): the arrow is cut off at the right edge, "it's
happening in many places". The browser's own arrow sits on the edge of the box, so pill (`.v4-select`) and rounded
frames clipped it. One rule in `web/src/app/globals.css` now gives every single-choice `<select>` a drawn chevron
12px inside the frame, with 34px of room for it on the right and an ellipsis for long labels (a lighter one in dark
mode). It uses `!important` longhands so inline `background:` or `padding:` styles can't drop it; the v4 field rule
sets `background-color` instead of the `background` shorthand for the same reason. Multi-select lists and the
Radix `Select` (its own icon) are untouched. No migration.
