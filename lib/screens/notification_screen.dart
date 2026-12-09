import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:olea_mobprog/constants.dart';
import 'package:olea_mobprog/widgets/custom_info.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<String> _names = [
    'Steve Rogers', 'Tony Stark', 'Natasha Romanoff', 'Bruce Banner',
    'Thor Odinson', 'Clint Barton', 'Wanda Maximoff', 'Peter Parker',
    'Stephen Strange', 'Carol Danvers',
  ];

  final List<String> _posts = [
    'I can do this all day!', 'I am Iron Man.', 'Mission accomplished.',
    'Lab results are in.', 'Hammer toss!', 'Never miss a shot.',
    'Reality is disappointing.', 'Web-slinging again.', 'Future check.',
    'Higher, further, faster.',
  ];

  final List<String> _actions = [
    'Liked your post', 'Commented on your post', 'Shared your post',
    'Mentioned you in a comment',
  ];

  final List<String> _dates = [
    'December 2024', 'November 2024', 'October 2024',
    'September 2024', 'August 2024',
  ];

  late final List<Map<String, dynamic>> notifications = List.generate(20, (i) {
    final name = _names[i % _names.length];
    return {
      'name': name,
      'post': _posts[i % _posts.length],
      'description': _actions[i % _actions.length],
      'date': _dates[i % _dates.length],
      'likes': (i * 37) % 500,
      // every 4th has no avatar -> person icon fallback
      'avatar': i % 4 == 3
          ? ''
          : 'https://api.dicebear.com/9.x/avataaars/png?seed=${Uri.encodeComponent(name)}',
      // every 3rd has no post image -> detail screen shows no photo
      'image': i % 3 == 0 ? '' : photoAt(i),
    };
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final item = notifications[index];
          return Column(
            children: [
              CustomInfo(
                name: item['name'] as String,
                post: item['post'] as String,
                description: item['description'] as String,
                date: item['date'] as String,
                numOfLikes: item['likes'] as int,
                avatarImage: item['avatar'] as String,
                imageUrl: item['image'] as String,
              ),
              const Divider(),
            ],
          );
        },
      ),
    );
  }
}