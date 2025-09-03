import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/enums/sport.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';
import 'package:grc/screens/feed/widgets/grc.comment.one_line.list_tile.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/grc.video_player.dart';
import 'package:grc/widgets/page_padding.dart';
import 'package:grc/widgets/share_button.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class FeedListPostCard extends StatefulWidget {
  const FeedListPostCard({
    super.key,
    required this.post,
    this.commentSnapshot,
    this.noOfCommentLimit,
    this.onTap,
  });

  final Post post;
  final Map<String, QuerySnapshot<Object?>>? commentSnapshot;
  final int? noOfCommentLimit;

  final void Function(Post post)? onTap;

  @override
  State<FeedListPostCard> createState() => _FeedListPostCardState();
}

class _FeedListPostCardState extends State<FeedListPostCard> {
  late Map<String, QuerySnapshot<Object?>> _commentSnapshot;

  bool loadYoutube = false;

  bool get hasMedia => widget.post.hasMedia;
  bool get hasNoMedia => !hasMedia;

  PageController pageController = PageController(initialPage: 0);

  // this icon button style is only needed inside post card
  ButtonStyle get iconButtonStyle => IconButton.styleFrom(
        fixedSize: const Size(25, 25),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(32),
        ),
        visualDensity: VisualDensity.compact,
        padding: EdgeInsets.zero,
      );

  // To reuse this post card with full screent view of the post
  /// noOfCommentLimit is used to limit the number of comments to be shown
  Query<Object?> get commentCollection => widget.noOfCommentLimit != null
      ? commentCol
          .where('postId', isEqualTo: widget.post.id)
          .orderBy('sort', descending: false)
          .limitToLast(widget.noOfCommentLimit!)
      : commentCol.where('postId', isEqualTo: widget.post.id).orderBy('sort', descending: false);

  @override
  void initState() {
    super.initState();
    _commentSnapshot = widget.commentSnapshot ?? {};
  }

  @override
  dispose() {
    // If you notice sometimes the app is slow in
    // debug mode, this is the reason or other undisposed streams
    // please also dispose all controllers as well
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => widget.onTap?.call(widget.post),
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: Theme.of(context).colorScheme.secondary.withAlpha(100),
              width: 0.7,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            /// Heading Container
            Container(
              padding: const EdgeInsets.fromLTRB(pageSpaceMd - 2, sizeMd, pageSpaceMd - 13, 0),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => UserService.instance.showPublicProfileScreen(context: context, uid: widget.post.uid),
                      child: Row(
                        children: [
                          UserAvatar(
                            uid: widget.post.uid,
                            radius: 24,
                            size: 48,
                          ),
                          spaceSm,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                UserText(
                                  overflow: TextOverflow.ellipsis,
                                  key: Key('${widget.post.id}_${widget.post.uid}'),
                                  field: 'name',
                                  uid: widget.post.uid,
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 0.9),
                                ),
                                UserDoc(
                                  uid: widget.post.uid,
                                  builder: (user) {
                                    final athlete = Athlete.fromUser(user);
                                    if (athlete.sport == null) {
                                      return const SizedBox.shrink();
                                    }
                                    return Text(
                                      (Sport.displayName[athlete.sport!] ?? '').toUpperCase(),
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium
                                          ?.copyWith(color: Theme.of(context).colorScheme.secondary),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  spaceSm,
                  DateTimeText(
                      type: DateTimeTextType.abbreviated,
                      dateTime: widget.post.createdAt,
                      style: TextStyle(color: Theme.of(context).colorScheme.secondary, fontSize: 11)),
                  PopupMenuButton<String>(
                    key: const Key('PostCardPopupMenuButton'),
                    //  Icon(Icons.more_horiz) might look better than FaIcon(FontAwesomeIcons.ellipsisH)
                    icon: const Icon(Icons.more_horiz),
                    iconSize: 26,
                    padding: EdgeInsets.zero,
                    itemBuilder: (context) => [
                      PopupMenuItem(
                          key: const Key('PostCardPopUpReplyButton'),
                          value: "reply",
                          child: Text("Reply".tr(ko: '답글'))),
                      if (widget.post.isMine) ...[
                        PopupMenuItem(
                            key: const Key('PostCardPopUpEditButton'),
                            value: "edit",
                            child: Text(tr.edit.tr(ko: '편집하다'))),
                        PopupMenuItem(
                            key: const Key('PostCardPopUpDeleteButton'),
                            value: "delete",
                            child: Text('Delete'.tr(ko: '삭제'))),
                      ],
                      if (!widget.post.isMine) ...[
                        PopupMenuItem(
                            key: const Key('PostCardPopUpReportButton'),
                            value: "report",
                            child: Text("Report".tr(ko: '보고서'))),
                        PopupMenuItem(
                          key: const Key('PostCardPopUpBlockButton'),
                          value: 'block',
                          child: UserBlocked(
                            otherUid: widget.post.uid,
                            notBlockedBuilder: (context) {
                              return Text('Block'.tr(ko: '차단'));
                            },
                            blockedBuilder: (context) {
                              return Text('Unblock'.tr(ko: '차단 해제'));
                            },
                          ),
                        ),
                      ],
                    ],
                    onSelected: (value) async {
                      if (value == "reply") {
                        CommentService.instance.showCommentEditBottomSheet(context, post: widget.post);
                      } else if (value == "delete") {
                        final re = await confirm(
                            context: context, title: 'Deleting Post', message: 'Are you sure you want to delete this?');
                        if (re == true) {
                          await widget.post.delete(deletedReason: 'This post has been deleted by user.');
                          toast(title: tr.delete, message: tr.delete);
                        }
                      } else if (value == "edit") {
                        PostService.instance.showEditScreen(context, post: widget.post);
                      } else if (value == 'report') {
                        ReportService.instance.showReportDialog(context: context, postId: widget.post.id);
                      } else if (value == 'block') {
                        final blocked = my!.hasBlocked(widget.post.uid);
                        if (blocked) {
                          await my!.unblock(widget.post.uid);
                        } else {
                          await my!.block(widget.post.uid);
                        }
                        final updatedBlocked = my!.hasBlocked(widget.post.uid);
                        toast(
                          title: updatedBlocked ? tr.block.tr(ko: '막힌') : tr.unblock.tr(ko: '차단 해제'),
                          message: updatedBlocked ? tr.blockMessage.tr(ko: '막힌') : tr.unblockMessage.tr(ko: '차단 해제됨'),
                        );
                      }
                    },
                  )
                ],
              ),
            ),

            if (my?.hasBlocked(widget.post.uid) != true)
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  spaceSm,
                  if (widget.post.youtubeId.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: sizeSm),
                      height: 224,
                      child: ClipRRect(
                        borderRadius: const BorderRadius.all(Radius.circular(24)),
                        child: StatefulBuilder(builder: (context, setYoutubeState) {
                          if (loadYoutube) {
                            return YouTube(
                              youtubeId: widget.post.youtubeId,
                              autoPlay: true,
                            );
                          }
                          return GestureDetector(
                            onTap: () {
                              setYoutubeState(() {
                                loadYoutube = true;
                              });
                            },
                            child: YouTubeThumbnail(
                              youtubeId: widget.post.youtubeId,
                              stackFit: StackFit.passthrough,
                              boxFit: BoxFit.cover,
                            ),
                          );
                        }),
                      ),
                    )
                  else if (widget.post.hasMedia && my?.hasBlocked(widget.post.uid) != true)
                    CarouselView(
                      height: 224,
                      showPageCounter: false,
                      controller: pageController,
                      widgets: [
                        if (widget.post.videoUrl.isNotEmpty)
                          GestureDetector(
                            key: const Key('PostCardViewImage'),
                            behavior: HitTestBehavior.opaque,
                            onTap: () {
                              showMediaPreview(widget.post, 0);
                            },
                            child: PagePadding.sm(
                              child: Container(
                                height: 224,
                                clipBehavior: Clip.hardEdge,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(24),
                                  color: Theme.of(context).colorScheme.secondary.withAlpha(20),
                                ),
                                child: GrcVideoPlayer(
                                  // we need option to show
                                  widget.post.videoUrl,
                                  key: Key(widget.post.videoUrl),
                                  fit: BoxFit.cover,
                                  networkPath: true,
                                  play: true,
                                  showVolumeIcon: true,
                                ),
                              ),
                            ),
                          ),
                        ...widget.post.urls
                            .asMap()
                            .entries
                            .map(
                              (e) => GestureDetector(
                                key: const Key('PostCardViewImage'),
                                behavior: HitTestBehavior.opaque,
                                onTap: () {
                                  showMediaPreview(widget.post, widget.post.videoUrl.isNotEmpty ? e.key + 1 : e.key);
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: sizeSm),
                                  height: 224,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(24),
                                    child: CachedNetworkImage(
                                      imageUrl: e.value,
                                      fit: BoxFit.cover,
                                      placeholder: (context, url) => const SizedBox.shrink(),
                                    ),
                                  ),
                                ),
                              ),
                            )
                            .toList()
                      ],
                    ),

                  if (hasMedia)
                    Padding(
                      padding: const EdgeInsets.only(bottom: xs + 3),
                      child: _actionButtons(),
                    ),

                  /// post titile
                  if (widget.post.title.isNotEmpty)
                    PagePadding.md(
                      child: Padding(
                        padding: const EdgeInsets.only(top: xs, bottom: xs),
                        child: PostTitle(
                          post: widget.post,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                    ),

                  /// post content
                  if (widget.post.content.isNotEmpty)
                    PagePadding.md(
                      child: Padding(
                        padding: const EdgeInsets.only(top: xs),
                        child: PostContentShowMore(post: widget.post),
                      ),
                    ),
                ],
              ),
            if (my?.hasBlocked(widget.post.uid) != true)
              PagePadding.md(
                child: Padding(
                  padding: const EdgeInsets.only(top: sm),
                  child: Wrap(
                    runSpacing: 0,
                    spacing: sizeXxs,
                    children: [
                      ...((widget.post.data?['hashtags'] ?? []) as List),
                    ]
                        .map((e) => Text(
                              '#$e',
                            ))
                        .toList(),
                  ),
                ),
              ),
            if (hasNoMedia)
              Padding(
                padding: const EdgeInsets.only(top: xs),
                child: _actionButtons(),
              ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (hasMedia) spaceSm else spaceXxs,
                // post & comment buttons
                if (widget.post.noOfComments > 5 && widget.noOfCommentLimit != null) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: pageSpaceMd - 12),
                    child: Row(
                      children: [
                        TextButton(
                          key: const Key('PostCardShowMoreCommentsButton'),
                          onPressed: () {
                            CommentService.instance.showCommentListBottomSheet(context, widget.post);
                          },
                          child: Text(tr.showMoreComments
                              .replaceAll("#no", widget.post.noOfComments.toString())
                              .tr(ko: '${widget.post.noOfComments} 개의 댓글 더 보기')),
                        ),
                      ],
                    ),
                  ),
                ],
                // list of comment
                Padding(
                  // The right padding: pageSpaceMd - 8 is to
                  // align the Like IconButton since it has
                  // some space already,
                  padding: const EdgeInsets.only(left: pageSpaceMd, right: pageSpaceMd - 8),
                  child: StreamBuilder(
                    initialData: _commentSnapshot[widget.post.id],
                    stream: commentCollection.snapshots(),
                    builder: (context, AsyncSnapshot<QuerySnapshot<Object?>> snapshot) {
                      if (snapshot.hasError) {
                        dog(snapshot.error.toString());
                        return Text('Something went wrong; ${snapshot.error.toString()}');
                      }
                      if (snapshot.hasData) {
                        _commentSnapshot[widget.post.id] = snapshot.data!;
                        List<Widget> children = [];
                        for (final doc in _commentSnapshot[widget.post.id]!.docs) {
                          final comment = Comment.fromDocumentSnapshot(doc);
                          children.add(
                            GrcCommentOneLineListTile(
                              comment: comment,
                              post: widget.post,
                            ),
                          );
                        }
                        return Column(children: children);
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ),
              ],
            ),
            spaceXxs,
            if (widget.post.noOfComments > 0) spaceXxs else spaceSm,
          ],
        ),
      ),
    );
  }

  // Need to review if need to separate widget
  Widget _actionButtons() {
    if (my?.hasBlocked(widget.post.uid) == true) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        spaceXs,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: pageSpaceMd - 10, vertical: 0),
          child: Row(
            children: [
              IconButton(
                key: const Key('PostCardCommentButton'),
                onPressed: () => CommentService.instance.showCommentEditBottomSheet(context, post: widget.post),
                icon: const FaIcon(FontAwesomeIcons.lightReply),
                iconSize: iconMd,
                style: iconButtonStyle,
                padding: EdgeInsets.zero,
              ),
              Database(
                path: pathPostLikedBy(widget.post.id),
                builder: (v, p) => IconButton(
                  key: const Key('PostCardLikeButton'),
                  onPressed: () => widget.post.like(),
                  icon: FaIcon(v != null ? FontAwesomeIcons.solidHeart : FontAwesomeIcons.lightHeart),
                  color:
                      v != null ? Theme.of(context).colorScheme.tertiary.tone(50).saturation(isDark ? 60 : 50) : null,
                  iconSize: iconMd,
                  style: iconButtonStyle,
                ),
              ),
              // Must not show this or open chat room when it's my Post
              if (widget.post.uid != myUid)
                IconButton(
                  onPressed: () async {
                    await User.get(widget.post.uid)
                        .then((u) => ChatService.instance.showChatRoom(context: context, user: u));
                  },
                  icon: const FaIcon(FontAwesomeIcons.lightComment),
                  iconSize: iconMd,
                  style: iconButtonStyle,
                ),
              ShareButton(
                post: widget.post,
                style: iconButtonStyle,
              ),
              const Spacer(),
              if (widget.post.urls.length > 1 && widget.post.youtubeId.isEmpty && widget.post.videoUrl.isEmpty)
                SizedBox(
                  width: 100,
                  height: 40,
                  child: Center(
                    child: SmoothPageIndicator(
                      controller: pageController,
                      count: widget.post.urls.length,
                      effect: ScrollingDotsEffect(
                        dotHeight: 4.5,
                        dotWidth: 4.5,
                        maxVisibleDots: 9,
                        activeDotColor: primary,
                        dotColor: onBackground,
                        activeDotScale: 2,
                        spacing: 8,
                      ),
                    ),
                  ),
                ),
              const Spacer(),
              const Spacer(),
              FavoriteButton(
                key: const Key('PostCardFavoriteButton'),
                postId: widget.post.id,
                builder: (re) => FaIcon(re ? FontAwesomeIcons.solidBookmark : FontAwesomeIcons.lightBookmark),
                onChanged: (re) => toast(
                  title: re ? tr.favorite : tr.unfavorite,
                  message: re ? tr.favoriteMessage : tr.unfavoriteMessage,
                ),
                iconSize: iconMd,
                style: iconButtonStyle,
              ),
            ],
          ),
        ),
        // like button
        PagePadding.md(
          child: Database(
            path: pathPostLikedBy(widget.post.id, all: true),
            builder: (n, str) {
              final likes = Map<String, bool?>.from(n ?? {});
              return likes.isEmpty
                  ? const SizedBox.shrink()
                  : GestureDetector(
                      child: Padding(
                        padding: const EdgeInsets.only(top: xs, right: sm),
                        child: Text(
                          key: const Key('PostCardShowLikesButton'),
                          "${likes.length} ${'Likes'.tr(ko: '좋아한다')}",
                          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                color: Theme.of(context).colorScheme.onBackground,
                              ),
                        ),
                      ),
                      onTap: () {
                        UserService.instance.showLikedByListScreen(
                          context: context,
                          uids: likes.keys.toList(),
                        );
                      },
                    );
            },
          ),
        ),
      ],
    );
  }

  void showMediaPreview(Post post, int index) {
    showGeneralDialog(
      context: context,
      pageBuilder: (context, _, __) {
        return CarouselScreen(
          title: post.videoUrl.isNotEmpty ? 'Video'.tr(ko: '동영상') : 'Images'.tr(ko: '이미지'),
          widgets: [
            if (post.videoUrl.isNotEmpty == true)
              GrcVideoPlayer(
                // we need option to show
                widget.post.videoUrl,
                fit: BoxFit.fitWidth,
                networkPath: true,
                play: true,
              ),
            ...post.urls.map((e) => CachedNetworkImage(imageUrl: e)).toList()
          ],
          onPageChanged: (index) {
            pageController.jumpToPage(index);
          },
          index: index,
        );
      },
    );
  }
}
