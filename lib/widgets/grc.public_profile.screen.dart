import 'package:fireflutter/fireflutter.dart' hide CacheService;
import 'package:flutter/material.dart';
import 'package:grc/global.dart';
import 'package:grc/services/cache.service.dart';
import 'package:grc/widgets/grc.public_profile.app_bar.dart';
import 'package:grc/widgets/profile.photos.grid_view.dart';
import 'package:grc/widgets/profile.posts.column_view.dart';

class GrcPublicProfileScreen extends StatefulWidget {
  static const String routeName = '/public_profile';
  const GrcPublicProfileScreen({super.key, this.uid, this.user});

  final String? uid;
  final User? user;

  @override
  State<GrcPublicProfileScreen> createState() => _PublicProfileScreenState();
}

class _PublicProfileScreenState extends State<GrcPublicProfileScreen> {
  String get uid => widget.uid ?? widget.user?.uid ?? myUid!;
  // Ongoing
  bool get isMyProfile => loggedIn && (uid == myUid) || (widget.uid == null && widget.user == null);

  String? currentLoadedImageUrl;
  String previousUrl = '';

  List<Post> photoGridPosts = [];

  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    // This is added because the postGrid is shrinking/growing when
    // the user is scrolling, and widget is not shown on the screen.
    CacheService.instance.userPosts.remove('photo_grid_${widget.uid}');
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        controller: _scrollController,
        physics: const ClampingScrollPhysics(),
        slivers: <Widget>[
          SliverList(
            delegate: SliverChildListDelegate([
              GrcPublicProfileAppBar(uid: uid),
            ]),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              UserDoc(
                uid: widget.uid ?? widget.user!.uid,
                builder: (user) {
                  if (!user.exists) return const SizedBox.shrink();
                  return ProfilePhotosGridView(key: Key('PublicProfilePhotoGrid_$uid'), uid: uid);
                },
              ),
              spaceMd,
              UserDoc(
                  uid: widget.uid ?? widget.user!.uid,
                  builder: (user) {
                    if (!user.exists) return const SizedBox.shrink();
                    return ProfilePostsColumnView(uid: uid, scrollController: _scrollController);
                  }),
              const SafeArea(top: false, child: spaceMd),
            ]),
          ),
        ],
      ),
    );
  }
}
