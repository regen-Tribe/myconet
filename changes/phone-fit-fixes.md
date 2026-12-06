---
bump: patch
title: Phone fixes: Members' Discover tab, the calendar bar on small phones, no zoom on forms
public:
  - On a phone, Members' Discover tab (and My offers, My requests, My profile) shows clearly as the view you're on.
  - On the smallest phones the calendar's Filter button fits on the screen again.
  - Tapping a field in Change password and older forms no longer zooms the page on an iPhone.
---
Sonia: "test for mobile and desktop visual side and vp optimization for mobile screens". A sweep of every page a
signed-in explorer sees at 320, 375, 768, 1024 and 1280 px found no page that scrolls sideways, and four faults:

- **Members More button** (`m01-network/members-v4.css`): on a view inside More (on a phone also Discover) the button
  had white text on no fill. `v4-review.css`'s "tabs that aren't on have no fill" rule (`.mbv__tab:not(.on)`) outranked
  the members rules; they now carry `.mbv` so they win.
- **Calendar bar at 320–360 px** (`m14-events/calendar-review.css`): the Filter button ran 16 px past the edge; the row's
  gaps and the view buttons' padding tighten below 361 px.
- **Fields under 16 px on phones** (`app/v4-mobile.css`): the 16 px rule lost to `v4-review.css`'s inline font-size bridge,
  so fields with an inline 9–15.5 px size (Change password) stayed at 11–15 px and iOS zoomed on focus. It now uses
  `:not(#_)` to outrank it.
- **Shell height** (`app/globals.css`): the app frame and the old drawer use `100dvh` after `100vh`, so the frame matches
  the visible screen while a phone browser's bars are showing.

No migration.
