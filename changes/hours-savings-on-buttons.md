---
bump: patch
title: Each hours button says what it takes off
public: On the booking's hours step, each hours button now shows how much those hours take off your stay, and the price shows as soon as you say yes.
---
Sonia (8 Dec, after v4.179.0): the price box under the hours "is not visible": it only appeared after picking hours.
Now each hours button on the booking's hours step (`m20-stays/book/BookFlow.tsx`) shows what those hours take off
the chosen place and dates ("−$420"), from the same `stayPrice()`, and before any hours are picked a line says the
stay's price and to pick hours to see what they take off. Style in `m20-stays/book.css` (`.sb-num em`). No migration.
