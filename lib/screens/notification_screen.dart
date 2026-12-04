import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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

  late final List<Map<String, String>> notifications = List.generate(20, (i) {
    final name = _names[i % _names.length];
    return {
      'name': name,
      'post': _posts[i % _posts.length],
      'description': _actions[i % _actions.length],
      // every 3rd one has no avatar -> fallback icon
      'avatar': i % 3 == 0
          ? ''
          : 'https://api.dicebear.com/9.x/avataaars/png?seed=${Uri.encodeComponent(name)}',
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
                name: item['name']!,
                post: 'Post: ${item['post']}',
                description: item['description']!,
                avatarImage: item['avatar'],
              ),
              const Divider(),
            ],
          );
        },
      ),
    );
  }
}