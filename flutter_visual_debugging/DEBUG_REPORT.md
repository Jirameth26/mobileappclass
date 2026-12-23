# Week 3 — Flutter UI Debug Report

**Student ID:** 116710905070-4  
**Repository URL:** https://github.com/Jirameth26/mobileappclass/tree/main/flutter_visual_debugging  
**AI assistance used?** Yes. I asked AI to help me check which Flutter layout properties to fix (like `Expanded`, `BoxDecoration`, and alignment) and double-check that I didn't miss any requirement from the checklist.

## Challenge 1 — Profile
**Visible problem(s):** The background was bright yellow, everything was pushed to the top-right corner, the avatar was too small and red, the text sizes and colors looked messy (huge blue ID, tiny red name), the About Me box was bright orange with purple text, and the button colors were hard to read.  
**Widget/property changed:** Changed `Scaffold` background to `Colors.grey.shade50`, centered the `AppBar` title with indigo background and white text, increased `Padding` to `20`, centered the `Column`, resized `CircleAvatar` to `radius: 40` in indigo, fixed the `TextStyle` sizes/colors and added `SizedBox` gaps, wrapped About Me in a rounded `Container` with `padding: 16`, and styled the `ElevatedButton` in indigo with white text.  
**Reason the fix works:** Centering the layout, fixing the font sizes, and using one consistent indigo theme makes the profile screen clean and easy to read.  
**Before screenshot:** `screenshots/challenge1_before.png`  
**After screenshot:** `screenshots/challenge1_after.png`

## Challenge 2 — Courses
**Visible problem(s):** The heading was small, red, and aligned to the right. The three courses had no card boxes, uneven gaps (`50` and `8`), small text, and the Data Science icon was red while the other two were indigo. The bottom button was lime with white text which was hard to see.  
**Widget/property changed:** Changed outer `Padding` to `20`, aligned the `Column` to the left, styled `Enrolled Courses` as `22 bold`, wrapped each course in `Expanded` and a rounded `Container` (`radius: 12`, `padding: 12`, `indigo.shade50`) with equal `SizedBox(width: 12)` gaps, changed `Icons.calculate` from red to indigo (`size: 28`), and updated the total text and button to indigo/white.  
**Reason the fix works:** Using `Expanded` with matching `Container` cards gives all three courses the same width so they fit cleanly on mobile screens without overflowing.  
**Before screenshot:** `screenshots/challenge2_before.png`  
**After screenshot:** `screenshots/challenge2_after.png`

## Challenge 3 — Schedule
**Visible problem(s):** Padding was too small, the heading was right-aligned and red, the two schedule boxes had clashing yellow and pink colors with red and green clock icons, and the long course names overflowed out of the `Row` on a 390px screen.  
**Widget/property changed:** Centered the `AppBar` title, set outer `Padding` to `20`, aligned `Monday` to the left (`22 bold`), styled both schedule boxes with matching rounded `Container`s (`indigo.shade50`, `padding: 16`) and indigo clock icons (`size: 24`), wrapped both long course title `Text` widgets in `Expanded` with `maxLines: 2` and `TextOverflow.ellipsis`, and changed the Tuesday text to grey (`14`).  
**Reason the fix works:** `Expanded` limits the text width to the remaining space in the `Row`, so long course names wrap to 2 lines and show `...` instead of causing a yellow/black overflow error.  
**Before screenshot:** `screenshots/challenge3_before.png`  
**After screenshot:** `screenshots/challenge3_after.png`  
**Narrow-screen evidence:** `screenshots/challenge3_narrow.png`

## Challenge 4 — Dashboard
**Visible problem(s):** The screen had a green background, uncentered AppBar title, tiny padding, right-aligned pink/red text, four service icons without cards (with the Tasks icon in red instead of indigo), an orange announcement box with purple text, and mismatched yellow and red buttons.  
**Widget/property changed:** Changed background to `Colors.grey.shade50`, centered the `AppBar` title, set `Padding` to `20` and left-aligned the `Column`, fixed the welcome title (`22 bold`) and subtitle (`15 grey`), wrapped all four services in `Expanded` + rounded `Container` cards, changed the Tasks icon to indigo (`size: 30`), restyled the announcement box in light blue (`blue.shade50`), and made both buttons equal-width indigo with white text.  
**Reason the fix works:** Putting the services in matching `Expanded` cards and fixing the color contrast makes the whole dashboard look like one consistent app.  
**Before screenshot:** `screenshots/challenge4_before.png`  
**After screenshot:** `screenshots/challenge4_after.png`

## Reflection
1. **Which error was hardest to recognize and why?** The `Row` text overflow in Challenge 3 on a narrow screen, because on a wide browser it can look okay until you resize it down to phone width (390px).
2. **What did you learn about Row, Column, and Container?** I learned that `Row` needs `Expanded` to stop long text from overflowing, `Column`'s `crossAxisAlignment` controls left/center/right alignment, and `Container` with `BoxDecoration` and `Padding` is how you build clean cards.
3. **What would you improve if you had another 30 minutes?** I would add a light border or shadow to the cards and test the layout on an even smaller screen width.
