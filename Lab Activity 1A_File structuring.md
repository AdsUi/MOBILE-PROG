# olea_mobprog

A Flutter app that replicates a simple Facebook-style newsfeed.
Lab Activity 1A: File Structuring | Design Pattern

## Lab Activity 1: Discussion

**Question:** Discuss how you integrate the Image to the newsfeed_card.dart and make it dynamic whether it has image or not.

**Answer:**

I added the image using Flutter's `Image.asset` widget, which loads the picture from
`assets/images/`. The folder is registered under `assets:` in `pubspec.yaml`, otherwise
Flutter cannot find the file.

To make it dynamic, `NewsfeedCard` has an optional `bool? hasImage` parameter and an
`imageAsset` path with a default value. In the `build` method, the image is placed in the
`Column` using a collection `if`:

    if (hasImage == true) ...[ ClipRRect(child: Image.asset(...)) ]

When `hasImage` is `true`, the image is inserted into the card. When it is `false` or `null`,
nothing is added, so the card shows only text. One reusable card therefore works for posts
with and without an image, and the screen only passes `hasImage: true` when needed.

I used `BoxFit.cover` with a fixed height so any photo fills the card width, `ClipRRect`
for rounded corners, and `errorBuilder` to show a placeholder if the file is missing.

Other enhancements:
- The profile icon was replaced with a `CircleAvatar`. An optional `avatarAsset` shows a
  profile photo, and the initial letter is used when none is given.
- The Like, Comment and Share buttons are now a reusable widget-based button (`_ActionButton`).

## Screenshots

| Before Enhancement | After Enhancement |
|---|---|
| ![before](screenshots/before.png) | ![after](screenshots/after.png) |

## How to Run

    flutter pub get
    flutter run