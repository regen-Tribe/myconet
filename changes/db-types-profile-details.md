---
bump: patch
title: "Database types know profile_details()"
public: Nothing changes on screen.
---
After v4.173.0's migration was applied on Protopia (7 Dec): `npm run db:types` adds `profile_details()` to
`core/types/supabase.ts`, and `loadProfileDetails` calls it without the `UntypedDb` cast. Its fallback (reading the
columns while a community hasn't applied the migration) stays until every community has.

No migration.
