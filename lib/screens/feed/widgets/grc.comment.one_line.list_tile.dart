import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';
import 'package:grc/services/translation.service.dart';

class GrcCommentOneLineListTile extends StatefulWidget {
  const GrcCommentOneLineListTile({
    super.key,
    required this.post,
    required this.comment,
    this.runSpacing = 8,
    this.fixedDepth,
    this.iconButtonStyle,
  });
  final Post post;
  final Comment comment;
  final double runSpacing;

  /// Fixed depth of the comment. If null, the depth of the comment will be used.
  final int? fixedDepth;

  /// The style of the icon button. If null, the default style will be used.
  final ButtonStyle? iconButtonStyle;

  @override
  State<GrcCommentOneLineListTile> createState() => _GrcCommentOneLineListTileState();
}

class _GrcCommentOneLineListTileState extends State<GrcCommentOneLineListTile> {
  bool? iLiked;

  bool get notBlocked => my != null && my!.hasBlocked(widget.comment.uid) == false;

  // Setting the runSpacing here helps us align different parts of the comment
  double get runSpacing => 12;

  // This will be used to indent the comment and align it with the display name.
  double get userAvatarSize => 40;
  double get userAvatarRadius => userAvatarSize / 2;

  // This padding is needed to align the comment content with the like icon.
  // If updating this, please review the right spacing and alignments
  double get rightPadding => 10;

  // NOTE that this is the same style used in the post card
  // if we have to make this a global style, we can move this to global.dart
  ButtonStyle get iconButtonStyle =>
      widget.iconButtonStyle ??
      IconButton.styleFrom(
        fixedSize: const Size(25, 25),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(32),
        ),
        visualDensity: VisualDensity.compact,
        padding: EdgeInsets.zero,
      );

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: EdgeInsets.only(left: indent(widget.fixedDepth ?? widget.comment.depth), top: xxs + 2, bottom: xxs),
        padding: const EdgeInsets.all(0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                UserAvatar(
                  uid: widget.comment.uid,
                  radius: userAvatarRadius,
                  size: userAvatarSize,
                  onTap: () => UserService.instance.showPublicProfileScreen(
                    context: context,
                    uid: widget.comment.uid,
                  ),
                ),
                // The gap based onn Figma design is 10,
                // added more so that the name is not too near to the avatar.
                SizedBox(width: runSpacing),
                Expanded(
                  child: UserText(
                    uid: widget.comment.uid,
                    field: "name",
                    key: Key('Comment_${widget.comment.id}_${widget.comment.uid}'),
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ),
                // const Spacer(),
                DateTimeText(
                  dateTime: widget.comment.createdAt,
                  style: TextStyle(color: secondary, fontSize: 11),
                  type: DateTimeTextType.abbreviated,
                ),
                if (notBlocked)
                  Database(
                    path: pathCommentLikedBy(widget.comment.id),
                    builder: (value, path) {
                      iLiked = value == true;
                      return likeButton();
                    },
                    onWaiting: iLiked != null ? likeButton() : const SizedBox.shrink(),
                  ),
              ],
            ),
            Container(
              margin: EdgeInsets.only(left: userAvatarSize + runSpacing, right: rightPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (widget.comment.urls.isNotEmpty && my?.hasBlocked(widget.comment.uid) != true) ...[
                    Container(
                      constraints: const BoxConstraints(
                        minHeight: 200,
                        maxHeight: 400,
                      ),
                      child: ClipRRect(
                        clipBehavior: Clip.hardEdge,
                        borderRadius: BorderRadius.circular(24),
                        child: DisplayMedia(
                          url: widget.comment.urls.first,
                        ),
                      ),
                    ),
                    spaceSm,
                  ],
                  if (widget.comment.deleted) ...[
                    Text(
                      'This comment has been deleted.'.tr(ko: '이 댓글은 삭제되었습니다.'),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontStyle: FontStyle.italic),
                    ),
                  ] else ...[
                    CommentContent(
                      comment: widget.comment,
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                    ),
                  ],
                ],
              ),
            ),
            // no of likes
            DatabaseCount(
              path: pathCommentLikedBy(widget.comment.id, all: true),
              builder: (n) => n == 0
                  ? const SizedBox.shrink()
                  : Container(
                      padding: const EdgeInsets.all(0),
                      margin: EdgeInsets.only(left: userAvatarSize + runSpacing, right: rightPadding),
                      child: n == 0
                          ? const SizedBox.shrink()
                          : GestureDetector(
                              child: Padding(
                                padding: const EdgeInsets.only(top: xs, right: sm),
                                child: Text(
                                  key: const Key('PostCardShowLikesButton'),
                                  '$n Likes'.tr(ko: '$n 좋아요'),
                                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                        color: Theme.of(context).colorScheme.onBackground,
                                      ),
                                ),
                              ),
                              onTap: () async {
                                UserService.instance.showLikedByListScreen(
                                    context: context,
                                    uids: await getKeys(
                                      pathCommentLikedBy(widget.comment.id, all: true),
                                    ));
                              },
                            ),
                    ),
            ),
            Container(
              // For the left: userAvatarSize + runSpacing - 10, the -10 is to align the reply button with the content.
              margin: EdgeInsets.only(left: userAvatarSize + runSpacing - 9, right: rightPadding),
              child: Row(
                children: [
                  // reply
                  IconButton(
                    // style: TextButton.styleFrom(
                    //   padding: const EdgeInsets.only(left: 0, right: 8),
                    //   minimumSize: Size.zero,
                    //   visualDensity: VisualDensity.compact,
                    // ),
                    onPressed: () {
                      if (my?.isDisabled ?? false) {
                        toast(title: tr.disabled, message: tr.disabledMessage);
                        return;
                      }
                      CommentService.instance.showCommentEditBottomSheet(
                        context,
                        post: widget.post,
                        parent: widget.comment,
                      );
                    },
                    style: iconButtonStyle,
                    iconSize: iconMd,
                    icon: const FaIcon(
                      FontAwesomeIcons.lightReply,
                    ),
                  ),
                  PopupMenuButton(
                    // If finalized, please recove this icon comment
                    // icon: const FaIcon(
                    //   FontAwesomeIcons.lightEllipsis,
                    //   size: iconMd,
                    // ),
                    // The Icons.more_horiz might look better than the FontAwesomeIcons.lightEllipsis
                    // Review also how to fix the space between the reply button and the more_horiz icon.
                    icon: const Icon(Icons.more_horiz),
                    itemBuilder: (context) {
                      return [
                        PopupMenuItem(
                          value: 'report',
                          child: Text('Report'.tr(ko: '신고')),
                        ),
                        if (widget.comment.uid == myUid)
                          PopupMenuItem(
                            value: 'edit',
                            child: Text('Edit'.tr(ko: '수정')),
                          ),
                        if (widget.comment.uid == myUid)
                          PopupMenuItem(
                            value: 'delete',
                            child: Text('Delete'.tr(ko: '삭제')),
                          )
                      ];
                    },
                    onSelected: (value) async {
                      if (value == 'edit') {
                        await CommentService.instance.showCommentEditBottomSheet(context, comment: widget.comment);
                      }
                      if (value == 'report') {
                        if (context.mounted) {
                          ReportService.instance.showReportDialog(
                            context: context,
                            commentId: widget.comment.id,
                            onExists: (id, type) => toast(
                                title: 'Already reported'.tr(ko: '이미 신고됨'),
                                message: 'You have reported this $type already.'.tr(ko: '이 $type 을 이미 보고하셨습니다.')),
                          );
                        }
                      }

                      //need delete function
                      if (value == 'delete') {
                        if (!mounted) return;
                        final re = await confirm(
                            context: context,
                            title: 'Delete Comment'.tr(ko: '댓글 삭제'),
                            message: 'Are you sure on deleting this comment?'.tr(ko: '정말로 삭제하시겠습니까?'));
                        if (re == true) {
                          await widget.comment.delete();
                          toast(
                              title: 'Comment deleted'.tr(ko: '댓글 삭제됨'),
                              message: 'Comment deleted successfully.'.tr(ko: '댓글이 삭제되었습니다.'));
                        }
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget likeButton() {
    return IconButton(
      visualDensity: VisualDensity.compact,
      onPressed: () => widget.comment.like(),
      icon: FaIcon(
        iLiked! ? FontAwesomeIcons.solidHeart : FontAwesomeIcons.lightHeart,
        size: iconMd,
        // Used tertiary color here
        // originally the color uses colorScheme.error which is kinda
        // confusing and the name is not helpful in the color.
        color: iLiked! ? Theme.of(context).colorScheme.tertiary.tone(50).saturation(isDark ? 60 : 50) : null,
      ),
    );
  }
}
