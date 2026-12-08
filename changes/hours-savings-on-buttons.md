---
bump: patch
title: Each hours button says what it takes off
public: On the booking's hours step, each hours button now shows what those hours take off a month, and the price box says what they take off your whole stay.
---
Sonia (8 Dec, after v4.179.0): the price box under the hours "is not visible": it only appeared after picking hours.
Now each hours button on the booking's hours step (`m20-stays/book/BookFlow.tsx`) shows what those hours take off
a month for the chosen place and dates ("−$300" for 10 hours, the unit of the rule "$150 off a month for every 5
hours"; the row is labelled "Hours a week, and what they take off a month"). Sonia asked "what time range?" of a whole-stay
amount, so the box now says "Off your 6 weeks: $300 a month for 10 hours a week". Before any hours are picked a line
gives the stay's price. Style in `m20-stays/book.css` (`.sb-num em`). No migration.
