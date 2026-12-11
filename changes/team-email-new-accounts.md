---
bump: minor
title: The team hears when someone makes an account
public: With the booking's team emails on, the team's inbox can also get an email when someone makes an account.
---
Sonia (Protopia, 11 Dec): "are all the sign up and booking emails going to protopiacr@gmail.com too? … so we are
updated", then "Yes, add sign-ups". Until now a new account emailed nobody; it only showed in the portal.

New instance switch `stays.signupEmail` (default off; → `STAYS_SIGNUP_EMAIL=1`, only with `stays.requests` on). When
it's on, the team's inbox(es) (`stays.teamEmail`, or the admins and hospitality lead) get **"New account on the
portal: <name>"** with the name, email and who invited them, and a button to Admin › People:

- after a Sign up (Join or the sign-in page), when the confirmation link is opened (`/auth/callback`; only a
  confirmation from the last 15 minutes, and never for a guest's placeholder, so a later sign-in sends nothing);
- when a guest makes their account on their stay's private link (`/api/stays/link/[token]/account`).

A booker who chooses a password in the booking form isn't announced: the "New request" email is about them. Sent
after the response through the booking's sender (`STAYS_SMTP_PASSWORD`), never from local dev. Files:
`modules/m20-stays/lib/signup-notice.ts` (new), `lib/messages.ts` (`toTeamNotice.newAccount`), the two routes,
`scripts/instance.mjs`, `instance.example/config.jsonc`, the module README. No migration.

Second brain: nothing new is written; the account is the portal's own record, as before.
