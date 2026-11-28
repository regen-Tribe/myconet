---
bump: patch
title: The migration check catches two files with the same number
public: Updates check that no two database changes share a number, so none is skipped by mistake.
---
Two branches each added a core migration numbered `20270110000000` (Stays' lead stage and Profile visibility, on
Protopia, 2026-11-28). `migrations:check` and the deploy check only compared core against a community's files, so
they didn't see it; merged, `supabase db push` would have applied one and skipped the other without a word.
`web/scripts/migration-check.mjs` (`checkMigrationFiles`) now also refuses two files with one number in the same
folder (`supabase/migrations/` or `instance/migrations/`). `npm run migrations:check` and every deploy stop on it.
`supabase/migrations/README.md` says so. No migration; no files renamed (Profile visibility's file was already
renumbered `20270111000000` on its branch; Protopia's database has `20270110000000` as `stays_lead`).
