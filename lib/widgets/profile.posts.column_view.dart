import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/widgets/profile.posts.column_view.show.dart';

class ProfilePostsColumnView extends StatefulWidget {
  const ProfilePostsColumnView({
    super.key,
    required this.uid,
    this.scrollController,
  });

  final String uid;
  final ScrollController? scrollController;

  @override
  State<ProfilePostsColumnView> createState() => _ProfilePostsColumnViewState();
}

class _ProfilePostsColumnViewState extends State<ProfilePostsColumnView> {
  int noOfPosts = 3;
  bool isLoading = false;
  List<Post> posts = [];

  @override
  void initState() {
    super.initState();
    widget.scrollController?.addListener(() {
      if (isLoading) return;
      if (!mounted) return;
      if (widget.scrollController!.position.pixels == widget.scrollController!.position.maxScrollExtent) {
        setState(() => noOfPosts += 3);
      }
    });
  }

  @override
  void dispose() {
    widget.scrollController?.removeListener(() {});
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: postCol
          .where('uid', isEqualTo: widget.uid)
          .orderBy('createdAt', descending: true)
          .limit(noOfPosts)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          isLoading = true;
          return ProfilePostsColumnViewShow(posts: posts, isLoading: isLoading);
        }
        if (!snapshot.hasData) return const SizedBox.shrink();
        posts = snapshot.data!.docs.map((e) => Post.fromDocumentSnapshot(e)).toList();
        isLoading = false;
        return ProfilePostsColumnViewShow(
          posts: posts,
          hasMore: snapshot.data!.docs.length == noOfPosts,
          onLoadMore: () => setState(() => noOfPosts += 3),
        );
      },
    );
  }
}
