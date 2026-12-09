import 'package:flutter/material.dart';

const String kAppName = 'Olealink';

const String kProfileName = 'Adrianne Gailord Olea';
const String kProfileFollowers = '1.2K';
const String kProfileFollowing = '699';
const String kProfileAvatar =
    'https://api.dicebear.com/9.x/avataaars/png?seed=Olea';
const String kProfileCover = 'https://picsum.photos/seed/profile_cover/800/400';

const Color fbPrimary = Color(0xFF00897B);
const Color fbSecondary = Color(0xFF00574B);
const Color fbDarkPrimary = Color(0xFF003D33);
const Color fbLightPrimary = Color(0xFF4EBAAA);
const Color fbTextColorWhite = Color(0xFFE0F2F1);

// Your local photos (put these files in assets/images/)
const List<String> kLocalPhotos = [
  'assets/images/photo1.jpg',
  'assets/images/photo2.jpg',
  'assets/images/photo3.jpg',
  'assets/images/photo4.jpg',
  'assets/images/photo5.jpg',
];

/// Returns a local photo path, cycling through the list.
String photoAt(int index) => kLocalPhotos[index % kLocalPhotos.length];

/// Accepts a network link or an asset path.
/// Returns null when the value is empty, so the caller can show a fallback.
ImageProvider? resolveImage(String? source) {
  if (source == null || source.trim().isEmpty) return null;
  final s = source.trim();
  if (s.startsWith('http://') || s.startsWith('https://')) {
    return NetworkImage(s);
  }
  return AssetImage(s);
}