---
bump: minor
title: Admins can delete a stay
public: Admins can delete a stay that was a test, a duplicate or a mistake, from More on its page. It leaves the portal and its bed is free again.
---
Alban: "how can i delete a guest from the bookings manually?" Until now an admin could only cancel or decline. Sonia:
"we should still store the deleted user data but not visible in the portal".

**More › Delete this stay** on a stay's page (admins only; asks first). `public.stay_delete` does it in one step: the
stay and everything on it (people, contacts, next step, payments, charges, log, its room booking as it was) is kept in
`public.stays_deleted`, which no signed-in person can read, and leaves the live tables, so no screen, count, email, daily
job or assistant shows it. The bed is freed (a shared room stays booked for the others), the private link stops working,
nobody is emailed. Refused when money came in (a payment checked, or seen by Wise): cancel it instead. A guest with no
account and no other stay also leaves People › Include people with no stay and Roles (`stays_hidden_profiles`), until
they book again. Phone, arrival details and emergency contact are still forgotten after 12 months, and a declined
request after 6. There is no undo in the portal: the kept copy can be put back by hand in the database.

**Migration: `20270128000000_stay_delete.sql`. Apply it before deploying**; without it, Delete shows an error and nothing
else changes. Proven by `supabase/tests/stay-delete-boundary.sql`. Decision #158.
