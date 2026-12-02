import 'package:flutter/material.dart';
import 'package:olea_mobprog/widgets/newsfeed_card.dart';

class Post {
  final String userName;
  final String content;
  final String date;
  final int likes;
  final bool hasImage;

  const Post({
    required this.userName,
    required this.content,
    required this.date,
    required this.likes,
    this.hasImage = false,
  });
}

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  static const List<Post> posts = [
    Post(userName: 'Steve Rogers', content: 'I can do this all day! #AvengersAssemble', date: '2 hours ago', likes: 10),
    Post(userName: 'Tony Stark', content: 'I am Iron Man. #GeniusBillionairePlayboyPhilanthropist', date: 'December 1, 2023', likes: 3000, hasImage: true),
    Post(userName: 'Natasha Romanoff', content: 'Mission accomplished. Coffee time.', date: 'November 30, 2023', likes: 450),
    Post(userName: 'Bruce Banner', content: 'Lab results are in. Please stay calm.', date: 'November 29, 2023', likes: 220, hasImage: true),
    Post(userName: 'Thor Odinson', content: 'Another day, another hammer toss!', date: 'November 28, 2023', likes: 980),
    Post(userName: 'Clint Barton', content: 'Never miss a shot.', date: 'November 27, 2023', likes: 135, hasImage: true),
    Post(userName: 'Wanda Maximoff', content: 'Reality is often disappointing.', date: 'November 26, 2023', likes: 760),
    Post(userName: 'Peter Parker', content: 'Homework or web-slinging? Both.', date: 'November 25, 2023', likes: 1200, hasImage: true),
    Post(userName: 'Stephen Strange', content: 'I have seen 14,000,605 futures.', date: 'November 24, 2023', likes: 530),
    Post(userName: 'Carol Danvers', content: 'Higher, further, faster.', date: 'November 23, 2023', likes: 890, hasImage: true),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return NewsfeedCard(
          userName: post.userName,
          postContent: post.content,
          date: post.date,
          numOfLikes: post.likes,
          hasImage: post.hasImage,
        );
      },
    );
  }
}