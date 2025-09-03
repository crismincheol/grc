import 'package:fireflutter/fireflutter.dart' hide CacheService;
import 'package:flutter/material.dart';
import 'package:grc/services/cache.service.dart';
import 'package:grc/widgets/profile.photos.grid_view.show.dart';

class ProfilePhotosGridView extends StatefulWidget {
  const ProfilePhotosGridView({
    super.key,
    required this.uid,
  });

  final String uid;

  @override
  State<ProfilePhotosGridView> createState() => _ProfilePhotosGridViewState();
}

class _ProfilePhotosGridViewState extends State<ProfilePhotosGridView> {
  /// Initial number of photos to show is 18
  /// noOfPhotos will be increased by 9 when user clicks the load more button.
  int noOfPhotos = 18;

  // Really need to have some way to cache because
  // Sliver delegate will rebuild the widget when scrolling.
  List<Post> get _posts => CacheService.instance.userPosts[widget.key.toString()] ?? [];
  set _posts(List<Post> posts) => CacheService.instance.userPosts[widget.key.toString()] = posts;

  @override
  Widget build(BuildContext context) {
    dog('rebuild ProfilePhotosGridView');
    return FutureBuilder(
      // There is no way to query if array is empty in Firestore.
      // but we can do something to not include null/not-exist in urls.
      // so, in creating and updating, we will save empty array as null
      // so that we can query if post has photos or not.
      future: postCol
          .where('uid', isEqualTo: widget.uid)
          .where('hasMedia', isEqualTo: true)
          .orderBy('createdAt', descending: true)
          .limit(noOfPhotos)
          .get(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return ProfilePhotosGridViewShow(posts: _posts, isLoading: true);
        }
        if (!snapshot.hasData) return const SizedBox.shrink();
        _posts = snapshot.data!.docs.map((e) => Post.fromDocumentSnapshot(e)).toList();

        // This will remove the posts that has no urls but uses [] instead of null.
        // Do not remove this because this will ensure that the posts has urls,
        // and prevent error when showing the photos.
        // _posts = _posts.where((e) => e.urls.isNotEmpty).toList();
        return ProfilePhotosGridViewShow(
          posts: _posts,
          hasMore: snapshot.data!.docs.length == noOfPhotos,
          onLoadMore: () => setState(() => noOfPhotos += 9),
        );
      },
    );
  }
}
