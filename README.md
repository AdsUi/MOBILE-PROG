## Lab Activity 2: Discussion

**Question:** Discuss how you manage to do the posts and the notification efficiently. Also, how you've accomplished the enhancement, and state the challenges and how you address them.

**Answer:**

**How I handled the posts.** At first I thought about copying the `NewsfeedCard` ten times,
but that would have been messy and hard to edit. So I made a small `Post` class that holds
the user name, content, date, likes, and whether the post has an image. I put 10 of them in
one list, and a `ListView.builder` turns each one into a card. This way the app only builds
what is on screen, and if I want to change a post, I just edit the data instead of the
layout.

**How I handled the notifications.** I made one reusable `NotificationWidget` that shows a
name, the post, and a short description. The notification screen then creates 20 items using
`List.generate` and shows them in a `ListView.builder` with a `Divider` between each one. I
didn't have to write 20 separate widgets, and adding more later is just a matter of changing
the data.

**The enhancements.**
- **Enhancement 1:** Every post now has its own like count, its own date, and a `hasImage`
  flag that decides whether the image placeholder shows up.
- **Enhancement 2:** The AppBar title is no longer fixed. I keep a list of titles and pick
  one using the selected tab index, so the title changes when I tap or swipe to another page.
- **Enhancement 3:** I added two more items to the bottom navigation bar, so there are now
  four: Home, Notifications, Profile, and Menu.
- **Enhancement 4:** I renamed the app to Olealink. The name lives in one place
  (`kAppName` in `constants.dart`), so I only have to change it once.
- **Enhancement 5:** I replaced the Facebook blue with my own teal color palette in
  `constants.dart`.

**Challenges and how I solved them.**
- **The AppBar title didn't always match the page.** Tapping the bar and swiping the pages
  are two different ways to change tabs, so I update `_selectedIndex` in both `onTap` and
  `onPageChanged`. Now they always stay in sync.
- **The bottom bar went white with more than three items.** Flutter switches to a "shifting"
  style once there are more than three, so I set the type to `BottomNavigationBarType.fixed`.
- **A red "No MaterialLocalizations found" error.** I had mixed two different Material
  imports across my files. Using the same import everywhere fixed it.
- **The image wouldn't load (404 error).** The file name didn't match the path in my code.
  I renamed the file, and I learned that hot reload doesn't pick up new assets, so I had to
  fully restart the app.
- **Missing fonts.** Frutiger and Klavika are paid fonts that I didn't have, so I used free
  ones, Open Sans and Rubik, under the same font family names. The code didn't need any
  changes.