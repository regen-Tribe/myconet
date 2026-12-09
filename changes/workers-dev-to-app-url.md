---
bump: patch
title: Old workers.dev links open the same page on the community's own domain
public: Links to the portal's old workers.dev address now open the same page on the community's own address, and sign-up emails bring you back to where you signed up.
---
Sonia: "all old myconet links for cf pages should be redirected exactly to the matched page at portal.protopia.community".
A community whose `appUrl` is its own domain still answered on `<worker>.<subdomain>.workers.dev`, so people could
sign up on one address and be sent back to the other, where a different account was signed in. `next.config.ts` now
redirects (308) every page on a `*.workers.dev` host to the same path and query on `appUrl`. `/api` is left alone so
webhooks that still post to the old address keep working. Nothing changes where `appUrl` is itself on workers.dev.
Communities moving to their own domain also set Supabase › Authentication › URL Configuration: Site URL to the new
address and add `<new address>/**` to the redirect list. No migration.
