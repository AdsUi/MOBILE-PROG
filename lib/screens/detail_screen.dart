import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:olea_mobprog/constants.dart';
import 'package:olea_mobprog/widgets/custom_text.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.imageUrl,
    required this.profileImageUrl,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _likes;
  bool _liked = false;

  @override
  void initState() {
    super.initState();
    _likes = widget.numOfLikes;
  }

  void _onLike() {
    setState(() {
      _likes++;
      _liked = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final imageProvider = resolveImage(widget.imageUrl);
    final avatarProvider = resolveImage(widget.profileImageUrl);

    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text(widget.userName)),
      body: Container(
        color: Colors.white,
        height: ScreenUtil().screenHeight,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              imageProvider == null
                  ? SizedBox(height: ScreenUtil().setHeight(0))
                  : Image(
                      image: imageProvider,
                      width: double.infinity,
                      fit: BoxFit.fitWidth,
                      loadingBuilder: (context, child, progress) {
                        if (progress == null) return child;
                        return Container(
                          width: double.infinity,
                          height: ScreenUtil().setHeight(250),
                          color: Colors.grey[200],
                          alignment: Alignment.center,
                          child: const CircularProgressIndicator(),
                        );
                      },
                      errorBuilder: (_, __, ___) => Container(
                        width: double.infinity,
                        height: ScreenUtil().setHeight(250),
                        color: Colors.grey[300],
                        alignment: Alignment.center,
                        child:
                            const Icon(Icons.broken_image, color: Colors.grey),
                      ),
                    ),
              SizedBox(height: ScreenUtil().setHeight(20)),
              Container(
                padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtil().setWidth(20)),
                child: Row(
                  children: [
                    avatarProvider == null
                        ? const Icon(Icons.person)
                        : CircleAvatar(
                            radius: ScreenUtil().setWidth(20),
                            backgroundImage: avatarProvider,
                            onBackgroundImageError: (_, __) {},
                          ),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: widget.userName,
                            fontSize: ScreenUtil().setSp(15),
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          Row(
                            children: [
                              CustomText(
                                text: widget.date,
                                fontSize: ScreenUtil().setSp(15),
                                color: Colors.grey,
                              ),
                              SizedBox(width: ScreenUtil().setWidth(3)),
                              Icon(Icons.public,
                                  color: Colors.grey,
                                  size: ScreenUtil().setSp(18)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.more_horiz, color: Colors.grey),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(15)),
              if (widget.postContent.isNotEmpty)
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: ScreenUtil().setWidth(20)),
                  child: CustomText(
                    text: widget.postContent,
                    fontSize: ScreenUtil().setSp(14),
                    color: Colors.black,
                  ),
                ),
              SizedBox(height: ScreenUtil().setHeight(15)),
              const Divider(),
              Container(
                padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtil().setWidth(20)),
                child: Row(
                  children: [
                    TextButton.icon(
                      onPressed: _onLike,
                      icon: Icon(
                        _liked
                            ? Icons.thumb_up
                            : Icons.thumb_up_alt_outlined,
                        color: _liked ? fbPrimary : fbDarkPrimary,
                        size: ScreenUtil().setSp(20),
                      ),
                      label: CustomText(
                        text: _likes == 0 ? 'Like' : _likes.toString(),
                        fontSize: ScreenUtil().setSp(12),
                        color: _liked ? fbPrimary : fbDarkPrimary,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(Icons.comment,
                          color: fbDarkPrimary, size: ScreenUtil().setSp(12)),
                      label: CustomText(
                        text: 'Comment',
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(Icons.share,
                          color: fbDarkPrimary, size: ScreenUtil().setSp(12)),
                      label: CustomText(
                        text: 'Share',
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}