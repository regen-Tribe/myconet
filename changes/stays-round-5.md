---
bump: patch
title: "Stays: link emails say whether they went out, People follows a checked payment, a clearer cancel"
public:
  - "Stays (communities that turn it on): after a booking request, the screen says whether we could email your private link, and \"Send it again\" says whether it went out; in Admin, \"Private link: Sent\" means the email really went out."
  - "Stays: after \"Check payment\" in People's side panel, its money and log update right away, and every stay gets the price list's estimate as a starting total."
  - "Stays: \"Yes, cancel\" says \"Cancelling…\" and can't be tapped twice; a cancelled stay that was paid says what was paid and what becomes of it; paying the whole stay offers both Wise links; Finish booking says VAT once."
---
From the Protopia community repo (Protopia PRs #324, #325 and #326, 29 Nov 2026, Sonia), behind the same switch as
v4.155.0 (`"stays": { "requests": true }`), **off by default**. No migration. Protopia's #286 (the next step) stays a
Protopia exception and is not here.

- **Honest link emails (#324):** `api/stays/request`, `api/stays/lost-link`, `api/stays/admin/[id]/link` and
  `lib/mail.ts` report whether the email went out; Admin shows it (`admin/link-status.ts`).
- **People (#325):** the side panel refreshes after Check payment; one estimate for every stay
  (`admin/contacts-server.ts`, `StayPage`, `SheetTable`), labels on the Approve form.
- **The last re-test items (#326):** Cancelling…, what a cancelled paid stay becomes (from the stay agreement), the
  whole stay paid with both Wise links, VAT said once in Finish booking.
