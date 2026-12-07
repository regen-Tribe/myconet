---
bump: minor
title: Change a paid stay's dates
public: Admins can change a stay's dates after it's paid, even while the guest is on site (Admin › Stays › a stay › Accommodation › Change dates). The room booking moves with them; if the room is already booked on those nights, it says so.
---
Oz, 7 Dec (Protopia): a guest left early and another wants to stay longer. Until now a stay's dates could change only
before it was paid ("Change room or dates", then Approve again); after that, only by moving the room in Bookings.

- **Migration `20270125000000_stay_change_dates.sql`** (core, every community):
  - New **`stay_change_dates(stay, arrives, leaves)`**, admins only, for a stay from Approved to On site. The stay
    takes the new dates and its room booking moves with it, in one go. A room already booked on those nights refuses
    it (the bookings' own no-overlap rule, 23P01); back-to-back is fine. A room the stay shares is stretched or
    shortened to cover everyone still in it, and the others keep their dates. The stay's log says what changed.
  - Someone on site whose new leaving day is already past moves to Departed, as the daily job would.
  - `private.stays_follow_booking` skips the room booking that function is moving (`myconet.stay_moves_bed`, set for
    the transaction), so a shared room's other stays don't follow it. Moving a room in Bookings still moves its stays.
- **Stay page** (`m20-stays/admin/StayPage.tsx`): Accommodation › **Change dates** for Deposit paid, Fully paid,
  Arriving and On site (before that, "Change room or dates" as before). It shows the nights before and after, and that
  the total stays the same until it's changed in Deal and payment. No email goes to the guest.
- **`POST /api/stays/admin/[id]/dates`** calls it.
- **Checked on a local Postgres:** `supabase/tests/stay-dates-boundary.sql` (23 checks: visitors, guests and leads
  refused; shorten, extend, clash refused, back to back, shared room both ways, Bookings still moves its stay, on site
  → Departed, safe to run again). `stays-boundary` (118), `tiers-boundary` (81), `stay-photos`, `agreement-copies` and
  `server-only-functions` still pass.

`core/types/supabase.ts` has the new function's type, as `npm run db:types` writes it.
