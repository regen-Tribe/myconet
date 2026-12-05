---
bump: minor
title: Up-to-date foundations: Next.js 16.5, the Cloudflare adapter and the PDF reader
public: Behind the scenes, MyCoNet now runs on the newest Next.js and Cloudflare tools, which close a set of published security issues. Nothing should look different.
---
From the 3 Dec code review (step 2). `npm audit` (production) went from 7 issues (1 critical, 5 high) to **0**:
- **next** 16.2.6 → **16.5.0** (and `eslint-config-next`): 16.2.12 still had critical advisories (remote code
  execution in image optimization / `next/og` / `use cache`, cache poisoning, SSRF); the first clean line is 16.4.5.
- **@opennextjs/cloudflare** 1.19 → **1.20.20** (needs next ≥16.4.5) and **wrangler** 4.90 → **4.171** (the adapter
  needs ^4.148).
- **pdfjs-dist** 5.7 → **6.5.438** (malicious-PDF code execution; used by the Blueprint import). 6.x closes a document
  through its loading task: `pdf-images.ts` keeps the task and calls `task.destroy()`. Its worker is on cdnjs (200).
- `npm audit fix` updated postcss, nanoid, sharp and source-map-js underneath. 4 moderate issues remain in dev-only
  tools (not shipped).

Checked: `tsc` clean, lint 0 errors. Built in RTRN's checkout with OpenNext 1.20.20 and uploaded as a **preview version**
(not deployed): /, /operations, /calendar, /members, /circles, /about, /join, /meetings, /governance, /changelog,
/auth/login 200 with no error screens; /dashboard and /profile/edit send visitors to sign in; redirects and 404s match
the live site; security headers present. **Communities:** run `npm install` after the update (new packages), then
deploy as usual. No migration.
