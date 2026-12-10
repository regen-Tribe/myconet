---
bump: patch
title: The booking page's key says what a faint icon means
public: On the booking page, the key under the places shows a faint icon and says "only some places on that card have it".
---
Sonia: "faint; only some of them? not sure what this means". On `/book`, the key under the place cards showed an empty
faint circle next to "Faint: only some of them". It now shows the faint icon itself (the desk or bathroom mark a card
shows faint) and reads "Faint: only some places on that card have it", and it appears only when a card has a faint
mark (`MarksKey`, `web/src/modules/m20-stays/book/places.tsx`). No migration.
