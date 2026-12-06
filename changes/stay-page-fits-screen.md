---
bump: patch
title: Your stay's private page fits the screen
public: On a phone, your stay's page keeps its button on screen, just above the menu. On a computer, the page starts right under the five steps.
---
Sonia (6 Dec), on the screenshots of v4.169.0's private page: "seems liek this might be optimized for screen size
better". The page (`m20-stays/book/StayStatus.tsx`, `book.css`), signed in:

- **Phone or tablet:** the button bar (Pay the rest, Finish booking…) is pinned just above the tab bar. It was at the end
  of a page a screen and a half long, under the tab bar. The shell's end padding is dropped on this page (sticky counts
  from inside it, so the bar floated mid-screen), and the assistant's button moves up out of the bar's way.
- **Every screen:** the five steps already say the step, so there's no mark or "Step 4 of 5" under them (about 60px on a
  phone). Without the steps (cancelled, declined) the mark and "Your stay at …" stay.
- **Computer:** the title and the stay's details start right under the steps, instead of centred with a band of empty
  page above them (at 1280 the bar cut off Keep me posted).

Decision #154 updated. Second brain: no knowledge created or changed (screens only). No migration, no new secret.
