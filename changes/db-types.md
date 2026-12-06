---
bump: patch
title: "Database types: every query knows its columns"
public:
  - Saving an offer without a category no longer fails without a word (Edit profile, Offers).
---
Protopia's cleanup plan, item 10: generated database types instead of hand casts.

- **`core/types/supabase.ts`** is generated from the schema by **`npm run db:types`** (`web/scripts/db-types.mjs`:
  `supabase gen types` for the project in `instance/config.jsonc`, or `-- <ref>`; needs `SUPABASE_ACCESS_TOKEN`). On top
  of the CLI's output: a database function's arguments may be null, and `Json` takes any object (a jsonb column holds
  the app's own shapes). Run it after a core migration lands and commit the file; every community has core's schema.
- **The three clients** (`core/lib/supabase/client.ts`, `server.ts`, `service.ts`) know the schema, and every helper
  that took a bare `SupabaseClient` takes a **`Db`** (`core/types/database.ts`, with `Tables<'x'>`, `TablesInsert`,
  `TablesUpdate`). A query's rows have their columns' types: **104 casts removed** (136 casts on query data before,
  45 after: what's left says a jsonb column's shape, a check-constrained column's values, or a join's shape).
  The assistant's Do and undo, whose tables are data, use `UntypedDb` on purpose.
- **What the types found:**
  - an offer saved without a category was refused by the database (`category` is required) and the save said nothing:
    now "Other" (Edit profile, Offers);
  - a task's priority is never null (`'none'` by default) and its progress always a number: the task types say so;
  - `profile_details()` (decision #71's limits on city, country and kinds of people) was never written as a
    migration, so every call failed and fell back to reading the columns: the code now reads them directly, as it
    always did in effect. The limits themselves are still to write (a migration, its own change);
  - a new place always gets a slug, and a new stay's `ref` is left to the database.
- `core/types/database.ts`: the pre-v2 hand types nothing used are gone (`UserProfile`, `Community` …).

No migration.
