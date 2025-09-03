import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/enums/sport.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';
import 'package:grc/services/translation.service.dart';

class FavoritePostCard extends StatelessWidget {
  const FavoritePostCard({super.key, required this.post});
  final Post post;

  double get userAvatarSize => 48;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: sm),
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(sm, 0, sm, 0),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: Theme.of(context).colorScheme.secondary.withAlpha(100),
                  width: 0.7,
                ),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                spaceSm,
                Row(
                  children: [
                    UserAvatar(
                      uid: post.uid,
                      radius: 24,
                      size: userAvatarSize,
                    ),
                    spaceSm,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        UserText(
                          key: Key('${post.id}_${post.uid}2'),
                          uid: post.uid,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 0.9),
                          field: 'name',
                        ),
                        UserDoc(
                          uid: post.uid,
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
                  ],
                ),
                Padding(
                  padding: EdgeInsets.only(top: xs, left: userAvatarSize + sm),
                  child: PostTitle(
                    post: post,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    top: sm,
                    left: userAvatarSize + sm,
                  ),
                  child: PostContentShowMore(post: post),
                ),
                spaceSm,
                Padding(
                  padding: EdgeInsets.only(top: xs, left: userAvatarSize + sm),
                  child: Text(
                    post.noOfComments == 0
                        ? 'No comments'.tr(ko: '코멘트가 없습니다.')
                        : '${post.noOfComments} ${"comments".tr(ko: '코멘트')}',
                    style: labelSmall,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        PostService.instance.showPostViewScreen(
                            context: context,
                            post: post,
                            onPressBackButton: (context, post) {
                              Navigator.of(context).pop();
                            });
                      },
                      child: Row(
                        children: [
                          Text(
                            'View Post'.tr(ko: '게시물 보기'),
                          ),
                          spaceXs,
                          const FaIcon(FontAwesomeIcons.chevronRight, size: 15),
                        ],
                      ),
                    ),
                    spaceXs,
                  ],
                ),
                spaceSm,
              ],
            ),
          ),
          Positioned(
            top: -6,
            right: sm,
            child: FavoriteButton(
              padding: EdgeInsets.zero,
              visualDensity: VisualDensity.compact,
              postId: post.id,
              builder: (re) => FaIcon(
                re ? FontAwesomeIcons.solidBookmark : FontAwesomeIcons.bookmark,
                size: 30,
              ),
              onChanged: (re) => toast(
                title: re ? tr.favorite.tr(ko: '가장 좋아하는') : tr.unfavorite.tr(ko: '좋아하지 않는다'),
                message: re ? tr.favoriteMessage.tr(ko: '즐겨찾기에 추가됨') : tr.unfavoriteMessage.tr(ko: '즐겨찾기에서 제거됨'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
