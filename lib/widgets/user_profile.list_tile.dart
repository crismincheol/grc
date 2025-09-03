import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/enums/user_type.enum.dart';
import 'package:grc/global.dart';

class UserProfileListTile extends StatefulWidget {
  const UserProfileListTile({
    super.key,
    required this.user,
  });

  final User user;

  @override
  State<UserProfileListTile> createState() => _UserProfileListTileState();
}

class _UserProfileListTileState extends State<UserProfileListTile> {
  User? myData;

  bool? iFavorited;
  bool? iLiked;

  int? noOfLikes;

  @override
  Widget build(BuildContext context) {
    final List positionsList =
        Set.from(widget.user.data['positions'] ?? []).toList();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: sm, vertical: xs),
      child: Container(
        padding: const EdgeInsets.all(0),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.secondary.withAlpha(20),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(sm, sm, sm, xxs),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  UserAvatar(
                    radius: 30,
                    size: 50,
                    uid: widget.user.uid,
                    onTap: () => UserService.instance.showPublicProfileScreen(
                        context: context, user: widget.user),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: sm),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              Text(
                                widget.user.name,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                widget.user.type.toUpperCase(),
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall!
                                    .copyWith(fontWeight: FontWeight.w300),
                              ),
                              spaceXs,
                              Text(
                                '| ',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall!
                                    .copyWith(fontWeight: FontWeight.w300),
                              ),
                              GestureDetector(
                                child: Text(
                                  '${widget.user.followers.length} Followers',
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall!
                                      .copyWith(fontWeight: FontWeight.w300),
                                ),
                                onTap: () {
                                  // show other user followeres followers screen
                                  // UserService.instance.showFollowersScreen(context: context, user: widget.user);
                                  // context.push(MyFollowersScreen.routeName);
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.only(left: xxl),
              width: double.maxFinite,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (widget.user.state.isNotEmpty)
                    Text(
                      widget.user.state,
                      textAlign: TextAlign.justify,
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (widget.user.data['position'] != null &&
                          widget.user.type == UserType.coach)
                        SizedBox(
                          width: 159,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Position',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium!
                                    .copyWith(fontWeight: FontWeight.w300),
                              ),
                              Text(
                                '${(widget.user.data["position"] as String).toUpperCase()} COACH',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      // position for player
                      if (widget.user.data["positions"] != null &&
                          widget.user.data["positions"].isNotEmpty &&
                          widget.user.type == UserType.player)
                        SizedBox(
                          width: 159,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Position',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium!
                                    .copyWith(fontWeight: FontWeight.w300),
                              ),
                              Wrap(
                                children:
                                    (widget.user.data["positions"] as List)
                                        .map((e) {
                                  final positionId = positionsList.indexOf(e);
                                  return Text(
                                      positionId + 1 == positionsList.length
                                          ? (e as String).toUpperCase()
                                          : '${(e as String).toUpperCase()}, ');
                                }).toList(),
                              ),
                            ],
                          ),
                        ),

                      if (widget.user.data["sport"] != null)
                        SizedBox(
                          width: 159,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Sport',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium!
                                    .copyWith(fontWeight: FontWeight.w300),
                              ),
                              Text(
                                (widget.user.data["sport"] as String)
                                    .toUpperCase(),
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                  spaceXs,
                  // position for coach
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (widget.user.data["school"] != null)
                        SizedBox(
                          width: 159,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'School',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium!
                                    .copyWith(fontWeight: FontWeight.w300),
                              ),
                              Text(
                                (widget.user.data["school"] as String)
                                    .toUpperCase(),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium!
                                    .copyWith(),
                              ),
                            ],
                          ),
                        ),
                      if (widget.user.data["country"] != null)
                        SizedBox(
                          width: 159,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Country',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium!
                                    .copyWith(fontWeight: FontWeight.w300),
                              ),
                              Text(
                                (widget.user.data["country"] as String)
                                    .toUpperCase(),
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                  spaceXs,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (widget.user.data["province"] != null)
                        SizedBox(
                          width: 159,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Province',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium!
                                    .copyWith(fontWeight: FontWeight.w300),
                              ),
                              Text(
                                (widget.user.data["province"] as String)
                                    .toUpperCase(),
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      if (widget.user.data["city"] != null)
                        SizedBox(
                          width: 159,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'City',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium!
                                    .copyWith(fontWeight: FontWeight.w300),
                              ),
                              Text(
                                (widget.user.data["city"] as String)
                                    .toUpperCase(),
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.only(left: xxs),
              width: double.maxFinite,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.max,
                children: [
                  IconButton(
                    onPressed: () => like(widget.user.uid),
                    icon: Database(
                      path: 'likes/${widget.user.uid}',
                      builder: (value, path) {
                        iLiked = value != null &&
                            (value as Map).containsKey(myData?.uid ?? '');
                        return likeButton();
                      },
                      onWaiting: iLiked == null
                          ? const SizedBox.shrink()
                          : likeButton(),
                    ),
                  ),
                  Database(
                    path: 'likes/${widget.user.uid}',
                    builder: (value, path) {
                      noOfLikes = value != null ? (value as Map).length : 0;
                      return noOfLikesText();
                    },
                    onWaiting:
                        noOfLikes == null ? const SizedBox() : noOfLikesText(),
                  ),
                  StreamBuilder(
                    stream:
                        Favorite.query(otherUid: widget.user.uid).snapshots(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        if (iFavorited == null) return const SizedBox.shrink();
                        return favoriteButton();
                      }
                      iFavorited = snapshot.data?.size == 1;
                      return favoriteButton();
                    },
                  ),
                  MyDoc(
                    builder: (me) {
                      myData = me;
                      return followUnfollowButton();
                    },
                    onLoading: myData == null
                        ? const SizedBox()
                        : followUnfollowButton(),
                  ),
                  const Spacer(),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget followUnfollowButton() {
    return TextButton(
      onPressed: () async {
        await FeedService.instance.follow(widget.user.uid);
      },
      child: Text(
          myData!.followings.contains(widget.user.uid) ? 'Unfollow' : 'Follow'),
    );
  }

  Widget favoriteButton() {
    return IconButton(
      onPressed: () async {
        await Favorite.toggle(otherUid: widget.user.uid);
      },
      icon: Icon(
        iFavorited! ? Icons.bookmark : Icons.bookmark_add_outlined,
        color: iFavorited! ? Theme.of(context).colorScheme.error : null,
      ),
    );
  }

  Widget noOfLikesText() {
    return Text(
      '${noOfLikes! > 0 ? noOfLikes : ""}',
      style: const TextStyle(fontWeight: FontWeight.w300),
    );
  }

  Widget likeButton() {
    return Icon(
      iLiked! ? Icons.favorite : Icons.favorite_border,
      color: iLiked! ? Theme.of(context).colorScheme.tertiary : null,
    );
  }
}
