---
bump: patch
title: Each hours button says what it takes off
public: On the booking's hours step, each hours button now shows what those hours take off a month, and the price reads like a receipt: the stay without hours, what your hours take off, and what you pay.
---
Sonia (8 Dec, after v4.179.0): the price box under the hours "is not visible": it only appeared after picking hours.
Now each hours button on the booking's hours step (`m20-stays/book/BookFlow.tsx`) shows what those hours take off
a month for the chosen place and dates ("−$300" for 10 hours, the unit of the rule "$150 off a month for every 5
hours"; the row is labelled "Hours a week, and what they take off a month"). Sonia asked "what time range?" of a whole-stay
amount, so the box now says "Off your 6 weeks: $300 a month for 10 hours a week". Before any hours are picked a line
gives the stay's price. Style in `m20-stays/book.css` (`.sb-num em`). No migration.
Then (Sonia, 8 Dec) the box became a receipt, the price without the discount on top and what they pay at the bottom
("6 weeks, without hours $3,861 / 10 hours a week ($300 a month) −$420 / You pay, incl. 13% VAT $3,441"), and the
work-trade sentence above it only shows when there's no box. The text above the buttons: "Choose how many hours a week
you'd like to contribute. Each choice shows its discount a month." Style `.sb-bill` in `m20-stays/book.css`.
