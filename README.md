## Lab Activity 3: Discussion

**Question:** Discuss how you integrate the widgets to another screen. What are the challenges
that you've encountered and how you addressed it.

**Answer:**

**Integrating the widgets.** For the Profile screen, I mostly reused what I already had instead
of building everything from scratch. The wall posts use `PostCard` (that's the old
`NewsfeedCard` after I renamed it), and the About tab uses `CustomInfo` (the old notification
widget). Since both take their data through the constructor, all I had to do was pass in
different values. I also made a `CustomButton` for the Follow and Message buttons so I could
reuse it later.

The profile page itself is a `Stack` for the cover photo and the avatar, with a `Column` below
it for my name, the follower counts and the buttons. After that comes a `TabBar` with a
`TabBarView` for Posts, About and Photos. The Photos tab uses `GridView.count` with two
columns. To connect everything, I put `ProfileScreen` in the `PageView` of `HomeScreen`, so
tapping the person icon opens it.

**Enhancements.**
- **Enhancement 1:** I changed the profile name to my own. I also made a small helper called
  `resolveImage()`. If the value is a link it loads a network image, if it starts with
  `assets/` it loads an asset image, and if it's empty it returns `null`. That way the
  posts, notifications and profile can all use either kind of image, and each one has a
  fallback (the first letter of the name, a person icon, or a gray box).
- **Enhancement 2:** The followers and following numbers are constants, so I can change them
  in one place.
- **Enhancement 3:** The wall posts reuse `PostCard`.
- **Enhancement 4:** The About tab has my own info, built with `CustomInfo` and icons.
- **Enhancement 5:** The Photos tab is built with `GridView.count`.

**Challenges and how I fixed them.**
- **Renaming the files broke my imports.** After I renamed `newsfeed_card.dart` to
  `post_card.dart` and `notification.dart` to `custom_info.dart`, the app wouldn't compile
  because the screens still used the old names. I searched the whole project for the old
  names and fixed every import and class name.
- **The Profile tab only showed the word "Profile".** My `home_screen.dart` still had the old
  placeholder text, so I replaced it with `ProfileScreen()`.
- **Empty or broken images.** An empty image value caused problems, so `resolveImage()`
  returns `null` for those and the widget shows a fallback. I also added error handlers for
  links that fail to load.
- **Network images on Chrome.** Some of the images didn't show up in the browser, so I
  checked that the fallbacks worked and used local images for my screenshots.
- **A bug in the `CustomButton` source code.** The line meant to lowercase the button type
  only compared the values, so it did nothing. I saved the lowercase value in a variable
  instead.
- **The tab height.** The `TabBarView` needs a fixed height inside a scrolling page, so I put
  it in a `SizedBox` and adjusted the size until it looked right.

## Screenshots (Lab 3)

| Before Enhancement | After Enhancement |
|---|---|
| ![before](screenshots/lab3_before.png) | ![after](screenshots/lab3_after.png) |

| Posts | About | Photos |
|---|---|---|
| ![posts](screenshots/lab3_posts.png) | ![about](screenshots/lab3_about.png) | ![photos](screenshots/lab3_photos.png) |