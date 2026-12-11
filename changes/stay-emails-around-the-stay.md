---
bump: minor
title: Emails before and after a stay, and when the team changes one
public:
  - Two days before arriving, guests get an email with how to get here and the community's welcome guide.
  - A day or two after they leave, guests get a thank you, with the link to leave a review.
  - Cancelling a stay or changing its dates, the team can email the guest about it.
  - The team gets an email when an arrival day passed and nobody confirmed the guest arrived.
---
Sonia (Protopia, 11 Dec), after a list of the emails the portal sends and the ones missing: "all of them".

- **Before arrival** (`toGuest.beforeArrival`, the daily job, once per stay): for a booked stay arriving in one or two
  days, **only when `stays.arrivalGuide` is set** (new setting: `{ "url": "https://…", "title": "your welcome guide" }`),
  which it links. Says the team will message them about their arrival time.
- **After the stay** (`toGuest.afterStay`, daily, once): one to three days after a stay moved to Departed, **only when
  `stays.reviewUrl` is set**; the button is that link.
- **Not arrived?** (`toTeamDaily.notArrived`, daily, once, never for test stays): the day after the arrival day of a stay
  still On site, not confirmed.
- **The team cancelled** (`toGuest.cancelledByTeam`): Cancel on the stay page now asks a second question, "Email <name>
  that the stay is cancelled?" (it used to say "No email is sent"); yes calls the new
  `/api/stays/admin/[id]/tell-cancelled`, once per stay. Cancelling from People's status chips still sends nothing.
- **New dates** (`toGuest.datesChanged`): Change dates has "Email <name> the new dates", ticked for a stay still to come
  and unticked once they're on site; `/api/stays/admin/[id]/dates` takes `tell`.

The daily job sends at most three of each a run (a Worker's outside calls), and each window is two or three days wide,
so the rest go the next morning. No old stay gets one: the windows only reach a few days back. No migration.

Not done: an email when a refund is sent. Refunds are settled by hand and the portal has no record of one yet; that
needs the money records first.

Second brain: nothing new is written; each email is logged on the stay (`stay_events`), as the others are.
