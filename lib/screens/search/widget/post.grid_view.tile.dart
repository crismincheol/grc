import 'package:cached_network_image/cached_network_image.dart';
import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/enums/school.dart';
import 'package:grc/enums/user_type.enum.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';
import 'package:grc/widgets/grc.video_player.dart';
import 'package:grc/models/athlete.dart';

class PostGridViewTile extends StatefulWidget {
  const PostGridViewTile({
    super.key,
    required this.post,
  });

  final Post post;

  @override
  State<PostGridViewTile> createState() => _PostGridViewTileState();
}

class _PostGridViewTileState extends State<PostGridViewTile> {
  User? user;
  Athlete? athlete;

  // initialize to get user
  @override
  void initState() {
    super.initState();
    init();
  }

  init() async {
    user = await UserService.instance.get(widget.post.uid);
    athlete = Athlete.fromUser(user!);
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        PostService.instance.showPostViewScreen(context: context, post: widget.post);
      },
      child: Container(
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.secondaryContainer,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Stack(
          fit: StackFit.passthrough,
          children: [
            widget.post.videoUrl.isNotEmpty
                ? GrcVideoPlayer(
                    key: ValueKey('post_search_${widget.post.videoUrl}'),
                    widget.post.videoUrl,
                    networkPath: true,
                    fit: BoxFit.cover,
                    play: true,
                  )
                : CachedNetworkImage(
                    imageUrl: widget.post.urls[0],
                    fit: BoxFit.cover,
                    errorWidget: (context, url, error) => Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.secondaryContainer,
                      ),
                    ),
                  ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: GradientBox(
                height: 120,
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
            if (user != null)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: sm, left: sm),
                      child: Align(
                        alignment: Alignment.topLeft,
                        child: UserAvatar(
                          uid: user?.uid,
                          radius: 24,
                          size: 48,
                          borderWidth: 1,
                          borderColor: Theme.of(context).colorScheme.background,
                        ),
                      ),
                    ),
                  ),

                  // like - message - follow buttons
                  Padding(
                    padding: const EdgeInsets.only(top: xs, right: xxs),
                    child: Wrap(
                      direction: Axis.vertical,
                      children: [
                        spaceXs,
                        // like button
                        SizedBox(
                          height: 26,
                          child: Database(
                            path: pathPostLikedBy(widget.post.id, all: true),
                            builder: (value, p) {
                              final likeData = Map<String, bool?>.from(value ?? {});
                              return IconButton(
                                visualDensity: VisualDensity.compact,
                                padding: EdgeInsets.zero,
                                onPressed: () => widget.post.like(),
                                icon: Stack(
                                  children: [
                                    likeData.containsKey(myUid)
                                        // value ?? false
                                        ? FaIcon(FontAwesomeIcons.solidHeart,
                                            color: Theme.of(context)
                                                .colorScheme
                                                .tertiary
                                                .tone(50)
                                                .saturation(isDark ? 60 : 50),
                                            size: 20)
                                        : const FaIcon(FontAwesomeIcons.lightHeart, color: Colors.white, size: 20),
                                    Positioned(
                                      top: 4.25,
                                      right: 0,
                                      left: 0,
                                      child: Text(
                                        value != null || likeData.isNotEmpty ? likeData.length.toString() : '',
                                        textAlign: TextAlign.center,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall!
                                            .copyWith(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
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
                        if (user?.uid != myUid) ...[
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
                              icon: const FaIcon(FontAwesomeIcons.lightComment, color: Colors.white, size: 19),
                            ),
                          ),
                          spaceXxs,
                          spaceXxxs,
                          if (user?.uid != null)
                            SizedBox(
                              height: 26,
                              child: FavoriteButton(
                                padding: EdgeInsets.zero,
                                visualDensity: VisualDensity.compact,
                                // otherUid: user!.uid,
                                postId: widget.post.id,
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
                          if (user?.uid != null)
                            MyDoc(
                              builder: (my) => SizedBox(
                                height: 26,
                                child: IconButton(
                                  key: const Key('UserSearchFollowButton'),
                                  padding: EdgeInsets.zero,
                                  visualDensity: VisualDensity.compact,
                                  onPressed: () async {
                                    await FeedService.instance.follow(user!.uid);
                                  },
                                  icon: FaIcon(
                                    my.followings.contains(user!.uid)
                                        ? FontAwesomeIcons.solidUserMinus
                                        : FontAwesomeIcons.lightUserPlus,
                                    color: my.followings.contains(user!.uid)
                                        ? Theme.of(context).colorScheme.tertiary.tone(50).saturation(isDark ? 60 : 50)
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
                ],
              ),
            Positioned(
              bottom: sm,
              left: sm,
              right: 40,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '${user?.name ?? ''}${user?.uid == myUid ? " (You)" : ""}',
                          style: Theme.of(context).textTheme.labelMedium!.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                              ),
                        ),
                        if (user?.type == UserType.player)
                          TextSpan(
                            text:
                                '${user?.age ?? ''}${user?.age != null && athlete?.schoolLevel != null ? ' | ' : ''}${School.level[athlete?.schoolLevel]?.displayName ?? ''}${athlete?.schoolGrade != null ? ' - ${athlete?.schoolGrade}' : ""}',
                            style: Theme.of(context).textTheme.labelSmall!.copyWith(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                        if (user?.type == UserType.coach)
                          if (athlete?.city != null)
                            TextSpan(
                              text: " | ${athlete?.city ?? ''}",
                              style: Theme.of(context).textTheme.labelSmall!.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                  ),
                            ),
                      ],
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  // add post content
                  if (widget.post.content.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: xs),
                      child: Text(
                        widget.post.content,
                        style: Theme.of(context).textTheme.labelSmall!.copyWith(color: Colors.white),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
