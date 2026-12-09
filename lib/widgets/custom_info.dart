import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:olea_mobprog/constants.dart';
import 'package:olea_mobprog/screens/detail_screen.dart';
import 'package:olea_mobprog/widgets/custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,
    this.icon,
    this.date = '',
    this.numOfLikes = 0,
    this.atProfiles = false,
    this.imageUrl = '',
  });

  final String? avatarImage;
  final String name;
  final String post;
  final String description;

  final IconData? icon;
  final String date;
  final int numOfLikes;
  final bool atProfiles;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    final provider = resolveImage(avatarImage);

    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: InkWell(
        onTap: () {
          if (atProfiles) {
            debugPrint('Navigating to profile of $name');
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: name,
                  postContent: post,
                  date: date,
                  numOfLikes: numOfLikes,
                  imageUrl: imageUrl,
                  profileImageUrl: avatarImage ?? '',
                ),
              ),
            );
          }
        },
        child: Row(
          children: [
            provider != null
                ? CircleAvatar(
                    radius: ScreenUtil().setSp(25),
                    backgroundColor: Colors.grey[300],
                    backgroundImage: provider,
                    onBackgroundImageError: (_, __) {},
                  )
                : Icon(icon ?? Icons.person, size: ScreenUtil().setSp(30)),
            SizedBox(width: ScreenUtil().setSp(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(20),
                    color: fbDarkPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                  CustomText(
                    text: atProfiles ? post : 'Posted: $post',
                    fontSize: ScreenUtil().setSp(13),
                    color: fbDarkPrimary,
                  ),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: fbDarkPrimary,
                    fontStyle: FontStyle.italic,
                  ),
                  if (date.isNotEmpty)
                    CustomText(
                      text: date,
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                ],
              ),
            ),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}