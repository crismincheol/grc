import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/services/translation.service.dart';

class UserActivityTileSubtitle extends StatelessWidget {
  const UserActivityTileSubtitle({
    super.key,
    required this.activity,
    required this.actor,
  });

  final ActivityLog activity;
  final User actor;

  @override
  Widget build(BuildContext context) {
    if (activity.action == Log.user.follow) {
      return actor.uid == my!.uid
          ? UserDoc(
              uid: activity.otherUid!,
              builder: (other) {
                return Text(
                  'You followed ${other.getDisplayName}'.tr(ko: '${other.getDisplayName} 님을 팔로우했습니다'),
                );
              })
          : Text(
              '${actor.getDisplayName} followed you'.tr(ko: '${actor.getDisplayName} 님이 당신을 팔로우했습니다'),
            );
    }

    if (activity.action == Log.user.viewProfile) {
      return actor.uid == activity.otherUid
          ? Text('You visited your profile '.tr(ko: '내 프로필을 방문했습니다'))
          : activity.otherUid == my!.uid
              ? Text('${actor.getDisplayName} visited your profile'.tr(ko: '${actor.getDisplayName}님이 당신의 프로필을 방문했습니다'))
              : UserDoc(
                  uid: activity.otherUid!,
                  builder: (other) {
                    return Text('You visted ${other.getDisplayName}\'s profile'
                        .tr(ko: '${other.getDisplayName}님의 프로필을 방문했습니다'));
                  });
    }

    if (activity.action == Log.user.like) {
      if (activity.type == Log.type.post) {
        return actor.uid == my!.uid
            ? PostDoc(
                live: false,
                onLoading: const SizedBox.shrink(),
                postId: activity.postId,
                builder: (Post post) {
                  return actor.uid == post.uid
                      ? Text(
                          'You liked your post ${post.title}'.tr(
                            ko: "당신은 게시물 ${post.title}을 좋아합니다",
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        )
                      : UserDoc(
                          uid: post.uid,
                          builder: (other) {
                            return Text(
                              'You liked ${other.getDisplayName}\'s posts ${post.title}'
                                  .tr(ko: '${other.getDisplayName}님의 게시물 ${post.title}을 좋아합니다'),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            );
                          });
                },
              )
            : PostDoc(
                live: false,
                onLoading: const SizedBox.shrink(),
                postId: activity.postId,
                builder: (Post post) {
                  return Text(
                    '${actor.getDisplayName} liked your posts ${post.title}'
                        .tr(ko: "${actor.getDisplayName}님이 게시물 ${post.title}을 좋아합니다"),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  );
                });
      } else if (activity.type == Log.type.comment) {
        return actor.uid == my!.uid
            ? CommentDoc(
                commentId: activity.commentId,
                builder: (Comment comment) {
                  return actor.uid == comment.uid
                      ? Text(
                          'You liked your comment ${comment.content.upTo(64)}'
                              .tr(ko: '당신은 댓글 ${comment.content.upTo(64)}을 좋아합니다'),
                        )
                      : Text(
                          'You liked ${actor.getDisplayName}\'s comment ${comment.content.upTo(64)}'
                              .tr(ko: '${actor.getDisplayName}님의 댓글 ${comment.content.upTo(64)}을 좋아합니다'),
                        );
                },
              )
            : CommentDoc(
                commentId: activity.commentId,
                builder: (Comment comment) {
                  return Text(
                    '${actor.getDisplayName} liked your comment ${comment.content.upTo(64)}'
                        .tr(ko: '${actor.getDisplayName}님이 댓글 ${comment.content.upTo(64)}을 좋아합니다'),
                  );
                },
              );
      } else if (activity.type == Log.type.user) {
        return activity.otherUid != actor.uid
            ? Text('${actor.getDisplayName} liked your profile'.tr(ko: '${actor.getDisplayName}님이 당신의 프로필을 좋아합니다'))
            : UserDoc(
                uid: activity.otherUid!,
                builder: (other) =>
                    Text('You liked ${other.getDisplayName} profile'.tr(ko: '${other.getDisplayName}님의 프로필을 좋아합니다')));
      }
    }
    return const SizedBox.shrink();
  }
}
