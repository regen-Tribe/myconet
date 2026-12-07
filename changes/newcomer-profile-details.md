---
bump: minor
title: "Before joining, the database keeps people's place and kinds private (decision #71)"
public: Before a steward accepts someone, they no longer reach other people's city, country or kinds of people, nor (where people don't choose who sees each part) their bios and requests. What people offer is open to everyone.
---
Decision #71 (Sonia, 23 Nov) in the database, which until now only the screens followed: any account, explorers
included, could read every member's city, country and kinds of people column by column. Written fresh from the 24 Nov
draft `newcomer_access`, which never shipped; its governance (#74), calendar (#72) and circle-join (#77) parts are not
in this.

- **Migration `20270124000000_newcomer_profile_details.sql`** (core, every community):
  - `user_profiles.city`, `country`, `user_types` leave the signed-in column grant; every other column stays (a
    community's own columns too, if they exist when it runs). New **`profile_details(ids)`** returns them: about
    yourself, to joining members and up, and with the eyes per section on, to whoever the person's About eye allows.
  - With the eyes off: bios and requests from joining (and your own); offers readable by everyone, visitors too;
    `profile_sections()` follows the same. With the eyes on, nothing else changes: the eyes already start "members"
    at joining.
  - `private.is_joining_or_above()`.
- **`loadProfileDetails`** (`core/lib/public-profile.ts`) reads through `profile_details()`; before the migration is
  applied it falls back to the columns, as before. Profile completion reads your own city and kinds the same way.
- **Catch:** `select('*')` on `user_profiles` now fails for signed-in people (core names its columns). A column added
  to `user_profiles` later needs `grant select (<column>) on public.user_profiles to authenticated`.
- **Checked on a local Postgres** (all core migrations, fake accounts): explorers are refused the three columns and
  `*`, see only their own details, bios and requests (eyes off), and still save their own city; joining members see
  everyone's; visitors are refused `profile_details()` and see offers only; with the eyes on, the About eye decides.

After applying: `npm run db:types`, then drop the `UntypedDb` cast in `loadProfileDetails`.
