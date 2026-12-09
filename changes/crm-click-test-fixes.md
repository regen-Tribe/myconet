---
bump: patch
title: Stays whose dates are over ask whether they came
public:
  - A booked stay whose last night has passed, with nobody marked arrived, now asks "Dates over: did they come?" instead of offering the Finish booking email.
  - Bed and food says the same thing in the side panel and on the stay page.
  - The work-trade estimate says the food is in what they pay.
  - People's tabs wrap onto two rows on a narrow phone, so Roles stays in view.
---
From the live click-test of the stays CRM (9 Dec, v4.180.5).

- An Approved, Deposit paid, Fully paid or Ready to arrive stay whose last night has passed and nobody marked arrived
  (`datesOver` in `admin/next-action.ts`): its next action is "Dates over: did they come?" (due today, admins), the stay
  page says what to do (Confirm arrival if they came, Cancelled if not), and no link email is offered or sent
  (`linkEmail`, the stay page's More, and `api/stays/admin/[id]/send-link` refuses it). Alban's stay, over since 4 Dec,
  still said Confirm arrival and offered "Email the Finish booking link".
- Bed and food: the side panel said "Their hours pay for a dorm bed" for a stay whose deal the team wrote down, while the
  stay page said "As agreed with the team". The row now carries `agreed` (a total or a deal note), as `lib/money.ts` does.
- The stay page's bare "· the money" link reads "· see Deal and payment".
- The work-trade estimate line says "they pay the difference from a dorm bed, and food", and the Food column's tooltip
  and the table's note say the food is part of To be paid (it always was; the wording made it look extra).
- People's tabs wrap onto two rows under 420px (`stays-admin.css`).
- The hours button's screen-reader label no longer says "not recorded" for a guest who doesn't volunteer; the table's
  note says a worked-out type is "(guessed)".

No migration.
