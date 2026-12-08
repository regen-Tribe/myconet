---
bump: minor
title: Past a month, each night is the monthly price ÷ 30 (a community setting)
public: Where the community has set it, a stay longer than a month costs the monthly price for each whole month and a 30th of it for every night after, whether it was booked that long or extended.
---
Alban, via Sonia, 8 Dec 2026: extending past a month is "monthly prorated", an extension, not a new reservation. A new
setting, `stays.monthProRata` in `instance/config.jsonc` (off by default; Protopia turns it on): after whole months,
`estimateStay` (`m15-bookings/lib/pricing.ts`) prices every night left at the monthly rate ÷ 30 instead of weeks and
nights. Stays under a month don't change; the long-stay discount and VAT work as before. Change your dates prices the
whole stay again, so an extension past a month follows it too (a one-month dorm stay at $1,200 extended by 10 nights:
$400 before VAT). The places' price list says "Past a month: each extra night is a 30th of the monthly price". Passed to
the app in `NEXT_PUBLIC_STAY_RULES` (`web/scripts/instance.mjs`). No migration.
