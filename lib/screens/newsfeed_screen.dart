import 'package:flutter/material.dart';
import 'package:olea_mobprog/constants.dart';
import 'package:olea_mobprog/widgets/post_card.dart';

class Post {
  final String userName;
  final String content;
  final String date;
  final int likes;
  final String avatar; // asset path, link, or '' (fallback)
  final String image; // asset path, link, or '' (no image)

  const Post({
    required this.userName,
    required this.content,
    required this.date,
    required this.likes,
    this.avatar = '',
    this.image = '',
  });
}

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  static const String _av = 'https://api.dicebear.com/9.x/avataaars/png?seed=';

  static final List<Post> posts = [
    Post(
      userName: 'Steve Rogers',
      content: 'I can do this all day! #AvengersAssemble',
      date: '2 hours ago',
      likes: 10,
      avatar: '${_av}Steve',
    ),
    Post(
      userName: 'Tony Stark',
      content: 'I am Iron Man. #GeniusBillionairePlayboyPhilanthropist',
      date: 'December 1, 2023',
      likes: 3000,
      avatar: '${_av}Tony',
      image: 'assets/images/iron_man.jpg',
    ),
    Post(
      userName: 'Natasha Romanoff',
      content: 'Mission accomplished. Coffee time.',
      date: 'November 30, 2023',
      likes: 450,
      avatar: '${_av}Natasha',
      image: photoAt(0),
    ),
    Post(
      userName: 'Bruce Banner',
      content: 'Lab results are in. Please stay calm.',
      date: 'November 29, 2023',
      likes: 220,
      avatar: '${_av}Bruce',
      image: photoAt(1),
    ),
    Post(
      userName: 'Thor Odinson',
      content: 'Another day, another hammer toss!',
      date: 'November 28, 2023',
      likes: 980,
      avatar: '${_av}Thor',
    ),
    Post(
      userName: 'Clint Barton',
      content: 'Never miss a shot.',
      date: 'November 27, 2023',
      likes: 135,
      avatar: '${_av}Clint',
      image: photoAt(2),
    ),
    Post(
      userName: 'Wanda Maximoff',
      content: 'Reality is often disappointing.',
      date: 'November 26, 2023',
      likes: 760,
      avatar: '${_av}Wanda',
    ),
    Post(
      userName: 'Peter Parker',
      content: 'Homework or web-slinging? Both.',
      date: 'November 25, 2023',
      likes: 1200,
      avatar: '${_av}Peter',
      image: photoAt(3),
    ),
    Post(
      userName: 'Stephen Strange',
      content: 'I have seen 14,000,605 futures.',
      date: 'November 24, 2023',
      likes: 530,
      avatar: '${_av}Stephen',
    ),
    Post(
      userName: 'Carol Danvers',
      content: 'Higher, further, faster.',
      date: 'November 23, 2023',
      likes: 890,
      avatar: '${_av}Carol',
      image: photoAt(4),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return PostCard(
          userName: post.userName,
          postContent: post.content,
          date: post.date,
          numOfLikes: post.likes,
          avatarImage: post.avatar,
          postImage: post.image,
        );
      },
    );
  }
}
