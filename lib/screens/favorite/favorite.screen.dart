import 'package:fireflutter/fireflutter.dart' hide CacheService;
import 'package:flutter/material.dart';
import 'package:grc/global.dart';
import 'package:grc/screens/favorite/favorite_post.card.dart';
import 'package:grc/screens/favorite/favorite_user.card.dart';
import 'package:grc/services/cache.service.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/grc.appbar_title.dart';
import 'package:grc/widgets/page_padding.dart';

class FavoriteScreen extends StatefulWidget {
  static String routeName = '/favorite';
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  // Sliver delegate will rebuild the widget when scrolling.

  // Please if we have better solution for rebuilding problem, please update this.
  Post? _getPost(String postId) => CacheService.instance.post[postId];
  set _post(Post post) => CacheService.instance.post[post.id] = post;

  @override
  void dispose() {
    CacheService.instance.post.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: GrcAppBarTitle(title: 'Favorite'.tr(ko: '즐겨찾기')),
      ),
      body: ListView(
        children: [
          PagePadding.sm(
            child: Text('Favorite User'.tr(ko: '즐겨찾는 사용자'), style: Theme.of(context).textTheme.labelMedium),
          ),
          spaceSm,
          SizedBox(
            height: 100,
            child: FavoriteListView(
              itemExtent: 290,
              scrollDirection: Axis.horizontal,
              type: FavoriteType.user,
              itemBuilder: (favorite) {
                return UserDoc(uid: favorite.otherUid!, builder: (user) => FavoriteUserCard(user: user));
              },
            ),
          ),
          spaceLg,
          PagePadding.sm(
            child: Text('Favorite Post'.tr(ko: '즐겨찾는 게시물'), style: Theme.of(context).textTheme.labelMedium),
          ),
          spaceSm,
          FavoriteListView(
            type: FavoriteType.post,
            shrinkWrap: true,
            pageSize: 40,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (favorite) {
              if (favorite.postId == null) return const SizedBox.shrink();
              return PostDoc(
                postId: favorite.postId,
                builder: (post) => FavoritePostCard(post: post),
                onLoading: _getPost(favorite.postId!) != null
                    ? FavoritePostCard(post: _getPost(favorite.postId!)!)
                    : const SizedBox.shrink(),
                onSnapshot: (post) => post != null ? _post = post : null,
              );
            },
          ),
          spaceMd,
        ],
      ),
    );
  }
}
