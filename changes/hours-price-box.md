---
bump: minor
title: The hours step shows the price and what the hours take off
public: When you pick your hours a week while booking a stay, you now see the price with your hours, how much they take off, and the price without them.
---
Alban (8 Dec, Protopia): "see if it's possible to display the price and the discount in this page (or the next one),
so people can know the discount that they are getting from contribution". The booking's hours step
(`m20-stays/book/BookFlow.tsx`, "Would you like to contribute time…") shows a small box under the hours that updates
as people pick 5, 10, 15, 20 or 25 hours: the stay's price with the hours, what they take off (every 5 hours a week
takes `stays.food.offPerMonth` off a month; from `stays.food.fromHours` on a long enough stay the hours pay for a dorm
bed and food is `stays.food.perDay` a day), and the price without them. It uses the same `stayPrice()` as Check and
send, so the numbers agree. Shown only when the hours take something off. Style in `m20-stays/book.css` (`.sb-price`).
No migration, nothing to set.
