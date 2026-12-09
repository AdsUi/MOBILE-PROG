import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:olea_mobprog/constants.dart';
import 'package:olea_mobprog/widgets/custom_button.dart';
import 'package:olea_mobprog/widgets/custom_info.dart';
import 'package:olea_mobprog/widgets/custom_text.dart';
import 'package:olea_mobprog/widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Enhancement 5: photo sources (asset path, link, or '' for a placeholder)
  static const List<String> _photoList = [
    'https://picsum.photos/seed/photo1/300/300',
    'https://picsum.photos/seed/photo2/300/300',
    'https://picsum.photos/seed/photo3/300/300',
    'https://picsum.photos/seed/photo4/300/300',
    'https://picsum.photos/seed/photo5/300/300',
    '', // empty on purpose: shows the placeholder
  ];

  @override
  Widget build(BuildContext context) {
    final avatarProvider = resolveImage(kProfileAvatar);
    final coverProvider = resolveImage(kProfileCover);

    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: coverProvider != null
                          ? DecorationImage(
                              image: coverProvider,
                              fit: BoxFit.cover,
                              onError: (_, __) {},
                            )
                          : null,
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: ScreenUtil().setWidth(50),
                          backgroundColor: Colors.grey[300],
                          backgroundImage: avatarProvider,
                          onBackgroundImageError: avatarProvider != null
                              ? (_, __) {}
                              : null,
                          child: avatarProvider == null
                              ? Icon(
                                  Icons.person,
                                  size: ScreenUtil().setWidth(50),
                                  color: Colors.grey,
                                )
                              : null,
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: kProfileName,
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomText(
                          text: kProfileFollowers,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: kProfileFollowing,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(
                          buttonName: 'Follow',
                          buttonType: 'elevated',
                          onPressed: () {},
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          buttonType: 'outlined',
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: fbDarkPrimary,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(1200),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Enhancement 3: wall posts reuse PostCard (formerly NewsfeedCard)
  Widget _posts() {
    return const SingleChildScrollView(
      physics: NeverScrollableScrollPhysics(),
      child: Column(
        children: [
          PostCard(
            userName: kProfileName,
            postContent: 'Finished my Flutter lab today!',
            date: 'Today at 10:30 AM',
            numOfLikes: 120,
            avatarImage: kProfileAvatar,
          ),
          PostCard(
            userName: kProfileName,
            postContent: 'Look at this view.',
            date: 'Yesterday at 3:45 PM',
            numOfLikes: 85,
            avatarImage: kProfileAvatar,
            postImage: 'https://picsum.photos/seed/wall/600/400',
          ),
          PostCard(
            userName: kProfileName,
            postContent: 'Coffee and code.',
            date: '2 days ago at 1:15 PM',
            numOfLikes: 95,
            avatarImage: kProfileAvatar,
          ),
        ],
      ),
    );
  }

  // Enhancement 4: About tab (atProfiles: true -> tapping does not open DetailScreen)
  Widget _about() {
    return const Column(
      children: [
        CustomInfo(
          name: 'Works',
          post: 'Student and mobile app developer',
          description: 'Learning Flutter',
          icon: Icons.work,
          atProfiles: true,
        ),
        CustomInfo(
          name: 'Education',
          post: 'Studies at National University',
          description: 'Bachelor of Science in Information Technology',
          icon: Icons.school,
          atProfiles: true,
        ),
        CustomInfo(
          name: 'Lives in',
          post: 'Quezon City',
          description: 'Philippines',
          icon: Icons.home,
          atProfiles: true,
        ),
        CustomInfo(
          name: 'Hobbies',
          post: 'Gaming, music and coding',
          description: 'Add your own hobbies',
          icon: Icons.favorite,
          atProfiles: true,
        ),
      ],
    );
  }

  // Enhancement 5: Photos tab using GridView.count
  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: _photoList.map(_photoTile).toList(),
    );
  }

  Widget _photoTile(String source) {
    final provider = resolveImage(source);
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: provider == null
          ? _placeholder()
          : Image(
              image: provider,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => _placeholder(),
            ),
    );
  }

  Widget _placeholder() {
    return Container(
      color: Colors.grey[300],
      child: const Icon(Icons.image_not_supported, color: Colors.grey),
    );
  }
}
