import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_ui_firestore/firebase_ui_firestore.dart';
import 'package:fireflutter/fireflutter.dart' hide Gender;
import 'package:flutter/material.dart';
import 'package:grc/enums/sport.dart';
import 'package:grc/enums/user_type.enum.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';
import 'package:grc/screens/search/widget/post.grid_view.tile.dart';
import 'package:grc/screens/search/widget/search.bar.with_filters.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/page_padding.dart';

class SearchScreen extends StatefulWidget {
  static const String routeName = '/search';

  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  double get toolbarHeight => 132 + (hasFilters ? 40 : 0);

  bool hasFilters = false;

  Filter? _filters;

  @override
  Widget build(BuildContext context) {
    dog('${_filters?.toJson()}');
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: NestedScrollView(
          floatHeaderSlivers: true,
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                floating: true,
                snap: true,
                expandedHeight: toolbarHeight,
                collapsedHeight: toolbarHeight,
                flexibleSpace: Column(
                  children: [
                    const SafeArea(
                      bottom: false,
                      child: spaceMd,
                    ),
                    PagePadding.sm(
                      child: SearchBarWithFilters(
                        onFiltersChanged: (hasFilters, filters) => setState(() {
                          this.hasFilters = hasFilters;
                          _filters = filters;
                        }),
                      ),
                    ),
                    TabBar(
                      tabs: [
                        Tab(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const FaIcon(
                                FontAwesomeIcons.thinMessage,
                                size: 16,
                              ),
                              spaceSm,
                              Text('Posts'.tr(ko: '게시물')),
                            ],
                          ),
                        ),
                        Tab(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const FaIcon(FontAwesomeIcons.thinUsers, size: 16),
                              spaceSm,
                              Text('Users'.tr(ko: '사용자')),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ];
          },
          body: TabBarView(
            children: [
              FirestoreQueryBuilder(
                query: _filters != null
                    ? Post.col
                        .where(Filter.and(_filters!, Filter('hasMedia', isEqualTo: true)))
                        .orderBy('createdAt', descending: true)
                    : Post.col.where('hasMedia', isEqualTo: true).orderBy('createdAt', descending: true),
                pageSize: 20,
                builder: (context, snapshot, _) {
                  if (snapshot.isFetching) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  if (snapshot.hasError) {
                    debugPrint('Error: ${snapshot.error}');
                    return Text('Something went wrong! ${snapshot.error}');
                  }
                  final postsWithMedia = snapshot.docs.where((postSnapshot) {
                    final post = Post.fromDocumentSnapshot(postSnapshot);
                    return post.hasMedia == true;
                  }).toList();
                  // This will fetch more posts if initially
                  // there is no results of posts with media
                  if (snapshot.hasMore && postsWithMedia.isEmpty) {
                    snapshot.fetchMore();
                  }
                  if (postsWithMedia.isEmpty) {
                    return Center(
                      child: Text('No posts found.'.tr(ko: '게시물이 없습니다.')),
                    );
                  }
                  return GridView.custom(
                    padding: const EdgeInsets.symmetric(horizontal: sm, vertical: sm),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      mainAxisSpacing: xs,
                      crossAxisSpacing: xs,
                      crossAxisCount: 2,
                      // childAspectRatio: 2 / 100,
                      mainAxisExtent: 260,
                    ),
                    childrenDelegate: SliverChildBuilderDelegate(
                      childCount: postsWithMedia.length,
                      (context, index) {
                        final post = Post.fromDocumentSnapshot(postsWithMedia[index]);
                        if (snapshot.hasMore && index + 1 == postsWithMedia.length) {
                          // Tell FirestoreQueryBuilder to try to obtain more items.
                          // It is safe to call this function from within the build method.
                          snapshot.fetchMore();
                        }
                        // Card for each post
                        return PostGridViewTile(post: post);
                      },
                    ),
                  );
                },
              ),
              FirestoreQueryBuilder(
                query: _filters != null
                    ? User.col.where(_filters!).orderBy('createdAt', descending: true)
                    : User.col.orderBy('createdAt', descending: true),
                pageSize: 20,
                builder: (context, snapshot, _) {
                  if (snapshot.isFetching) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  if (snapshot.hasError) {
                    debugPrint('Error: ${snapshot.error}');
                    return Text('Something went wrong! ${snapshot.error}');
                  }

                  if (snapshot.hasMore) {
                    snapshot.fetchMore();
                  }

                  return GridView.custom(
                    padding: const EdgeInsets.symmetric(horizontal: sm, vertical: sm),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      mainAxisSpacing: xs,
                      crossAxisSpacing: xs,
                      crossAxisCount: 2,
                      mainAxisExtent: 250,
                    ),
                    childrenDelegate: SliverChildBuilderDelegate(
                      childCount: snapshot.docs.length,
                      (context, index) {
                        final user = User.fromDocumentSnapshot(snapshot.docs[index]);
                        final athlete = Athlete.fromUser(user);
                        return GestureDetector(
                          onTap: () {
                            UserService.instance.showPublicProfileScreen(context: context, user: user);
                          },
                          child: Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: user.stateImageUrl.isNotEmpty || user.photoUrl.isNotEmpty
                                    ? Stack(
                                        fit: StackFit.expand,
                                        children: [
                                          CachedNetworkImage(
                                            imageUrl:
                                                user.stateImageUrl.isNotEmpty ? user.stateImageUrl : user.photoUrl,
                                            fit: BoxFit.cover,
                                            errorWidget: (context, url, error) {
                                              return Container(
                                                color: Theme.of(context).colorScheme.primary,
                                              );
                                            },
                                          ),
                                          Positioned(
                                            top: 0,
                                            left: 0,
                                            right: 0,
                                            child: GradientBox(
                                              height: 100,
                                              colors: [
                                                Colors.black.withOpacity(0.9),
                                                Colors.transparent,
                                              ],
                                            ),
                                          ),
                                          Positioned(
                                            bottom: 0,
                                            left: 0,
                                            right: 0,
                                            child: GradientBox(
                                              height: 100,
                                              colors: [
                                                Colors.transparent,
                                                Colors.black.withOpacity(0.9),
                                              ],
                                            ),
                                          ),
                                        ],
                                      )
                                    : Container(color: Theme.of(context).colorScheme.primary),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(sm),
                                child: UserAvatar(
                                  user: user,
                                  radius: 28,
                                  size: 56,
                                  borderWidth: 1,
                                  borderColor: Theme.of(context).colorScheme.background,
                                ),
                              ),
                              Positioned(
                                top: 0,
                                right: 0,
                                child: Padding(
                                  padding: const EdgeInsets.only(top: xs, right: xxs),
                                  child: Wrap(
                                    direction: Axis.vertical,
                                    children: [
                                      spaceXs,
                                      // like button
                                      SizedBox(
                                        height: 26,
                                        child: Database(
                                          path: pathUserLiked(user.uid, all: true),
                                          builder: (value, p) {
                                            final likeData = Map<String, bool?>.from(value ?? {});
                                            return IconButton(
                                              visualDensity: VisualDensity.compact,
                                              padding: EdgeInsets.zero,
                                              onPressed: () => my?.like(user.uid),
                                              icon: Stack(
                                                children: [
                                                  likeData.containsKey(myUid)
                                                      ? FaIcon(
                                                          FontAwesomeIcons.solidHeart,
                                                          color: Theme.of(context)
                                                              .colorScheme
                                                              .tertiary
                                                              .tone(50)
                                                              .saturation(isDark ? 60 : 50),
                                                          size: 20,
                                                        )
                                                      : const FaIcon(
                                                          FontAwesomeIcons.lightHeart,
                                                          color: Colors.white,
                                                          size: 20,
                                                        ),
                                                  Positioned(
                                                    top: 4.25,
                                                    right: 0,
                                                    left: 0,
                                                    child: Text(
                                                      value != null || likeData.isNotEmpty
                                                          ? likeData.length.toString()
                                                          : '',
                                                      textAlign: TextAlign.center,
                                                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                                                          color: Colors.white,
                                                          fontSize: 10,
                                                          fontWeight: FontWeight.bold),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                          onWaiting: const Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 10.0),
                                            child: FaIcon(FontAwesomeIcons.lightHeart, color: Colors.white, size: 20),
                                          ),
                                        ),
                                      ),
                                      spaceXxs,
                                      if (user.uid != myUid) ...[
                                        // message button
                                        SizedBox(
                                          height: 26,
                                          child: IconButton(
                                            key: const Key('UserSearchMessageButton'),
                                            visualDensity: VisualDensity.compact,
                                            padding: EdgeInsets.zero,
                                            onPressed: () => ChatService.instance.showChatRoom(
                                              context: context,
                                              user: user,
                                            ),
                                            icon: const FaIcon(FontAwesomeIcons.lightComment,
                                                color: Colors.white, size: 19),
                                          ),
                                        ),
                                        spaceXxs,
                                        spaceXxxs,
                                        SizedBox(
                                          height: 26,
                                          child: FavoriteButton(
                                            padding: EdgeInsets.zero,
                                            visualDensity: VisualDensity.compact,
                                            otherUid: user.uid,
                                            builder: (re) => FaIcon(
                                              re ? FontAwesomeIcons.solidBookmark : FontAwesomeIcons.lightBookmark,
                                              color: re ? Colors.yellow : Colors.white,
                                              size: 19,
                                            ),
                                            onChanged: (re) => toast(
                                              title: re ? tr.favorite : tr.unfavorite,
                                              message: re ? tr.favoriteMessage : tr.unfavoriteMessage,
                                            ),
                                          ),
                                        ),
                                        spaceXxs,
                                        // follow button
                                        MyDoc(
                                          builder: (my) => SizedBox(
                                            height: 26,
                                            child: IconButton(
                                              key: const Key('UserSearchFollowButton'),
                                              padding: EdgeInsets.zero,
                                              visualDensity: VisualDensity.compact,
                                              onPressed: () async {
                                                await FeedService.instance.follow(user.uid);
                                              },
                                              icon: FaIcon(
                                                my.followings.contains(user.uid)
                                                    ? FontAwesomeIcons.solidUserMinus
                                                    : FontAwesomeIcons.lightUserPlus,
                                                color: my.followings.contains(user.uid)
                                                    ? Theme.of(context)
                                                        .colorScheme
                                                        .tertiary
                                                        .tone(50)
                                                        .saturation(isDark ? 60 : 50)
                                                    : Colors.white,
                                                size: 16,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ),
                              spaceLg,
                              Positioned(
                                bottom: 0,
                                left: 0,
                                right: 0,
                                child: Padding(
                                  padding: const EdgeInsets.all(sm),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text.rich(
                                        TextSpan(
                                          children: [
                                            TextSpan(
                                              text: '${user.name}\n',
                                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                                    color: Theme.of(context).colorScheme.background,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                            ),
                                            TextSpan(
                                              text: athlete.sport != null ? Sport.displayName[athlete.sport] ?? "" : '',
                                              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                                    color: Theme.of(context).colorScheme.background,
                                                  ),
                                            ),
                                            if (athlete.user.type == UserType.player && athlete.positions.isNotEmpty)
                                              TextSpan(
                                                text: ' - ',
                                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                                      color: Theme.of(context).colorScheme.background,
                                                    ),
                                              ),
                                            if (athlete.user.type == UserType.player && athlete.positions.isNotEmpty)
                                              TextSpan(
                                                text: athlete.positionsToString,
                                                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                                      color: Theme.of(context).colorScheme.background,
                                                    ),
                                              ),
                                          ],
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
