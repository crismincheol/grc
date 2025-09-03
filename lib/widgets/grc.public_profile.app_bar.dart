import 'package:cached_network_image/cached_network_image.dart';
import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/enums/school.dart';
import 'package:grc/enums/sport.dart';
import 'package:grc/enums/user_type.enum.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';
import 'package:grc/services/translation.service.dart';
import 'package:share_plus/share_plus.dart';

class GrcPublicProfileAppBar extends StatefulWidget {
  const GrcPublicProfileAppBar({
    super.key,
    required this.uid,
  });

  final String uid;

  @override
  State<GrcPublicProfileAppBar> createState() => _GrcPublicProfileAppBarState();
}

class _GrcPublicProfileAppBarState extends State<GrcPublicProfileAppBar> {
  double get _topPadding => MediaQuery.of(context).padding.top;
  double get _backgroundHeight => 245;
  double get _avatarSize => 96.0;
  double get _borderRadius => 24.0;
  double get _avatarBorderWidth => 2;
  double get _bottomHeight => _avatarSize + _avatarBorderWidth * 2 + 20;
  double get _overlapHeight => _avatarSize / 2;
  double get _totalHeight => _backgroundHeight + _bottomHeight + _topPadding - _overlapHeight;
  double get _sidePadding => _borderRadius;

  bool favoriteData = false;

  @override
  Widget build(BuildContext context) {
    return UserDoc(
      uid: widget.uid,
      builder: (user) {
        final athlete = Athlete.fromUser(user);
        final hasStateImageUrl = user.stateImageUrl.isNotEmpty;
        return SizedBox(
          height: _totalHeight + 2,
          child: Stack(
            children: [
              if (user.stateImageUrl.isNotEmpty)
                Container(
                  height: _backgroundHeight + _topPadding,
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(_borderRadius),
                      bottomRight: Radius.circular(_borderRadius),
                    ),
                    image: DecorationImage(
                      image: CachedNetworkImageProvider(user.stateImageUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Stack(
                    children: [
                      GradientBox(
                        height: _backgroundHeight / 2,
                        colors: [
                          Colors.black.withAlpha(200),
                          Colors.black.withAlpha(180),
                          Colors.black.withAlpha(150),
                          Colors.black.withAlpha(100),
                          Colors.black.withAlpha(0),
                        ],
                      ),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: GradientBox(
                          height: _backgroundHeight / 2,
                          colors: [
                            Colors.black.withAlpha(0),
                            Colors.black.withAlpha(200),
                          ],
                        ),
                      ),
                    ],
                  ),
                )
              else
                Container(
                  height: _backgroundHeight + _topPadding,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(_borderRadius),
                      bottomRight: Radius.circular(_borderRadius),
                    ),
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: _sidePadding - 20,
                    vertical: 6,
                  ),
                  child: Row(
                    children: [
                      if (context.canPop())
                        IconButton(
                          onPressed: () {
                            context.pop();
                          },
                          icon: FaIcon(
                            FontAwesomeIcons.lightChevronLeft,
                            color: hasStateImageUrl ? Colors.white : colorScheme.onPrimary,
                          ),
                        ),
                      const Spacer(),
                      if (loggedIn)
                        PopupMenuButton(
                          icon: FaIcon(
                            FontAwesomeIcons.lightBars,
                            color: hasStateImageUrl ? Colors.white : colorScheme.onPrimary,
                          ),
                          itemBuilder: (context) {
                            return [
                              if (user.uid != myUid) ...[
                                PopupMenuItem(
                                  value: 'follow',
                                  child: MyDoc(builder: (my) {
                                    return Text(
                                      my.followings.contains(user.uid)
                                          ? 'Unfollow'.tr(ko: '언팔로우하다')
                                          : 'Follow'.tr(ko: '팔로우'),
                                    );
                                  }),
                                ),
                                PopupMenuItem(
                                  value: 'chat',
                                  child: Text('Chat'.tr(ko: '채팅하기')),
                                ),
                                PopupMenuItem(
                                  value: 'favorite',
                                  child: StreamBuilder(
                                      // otherUid: user.uid,
                                      stream: Favorite.query(
                                        otherUid: user.uid,
                                      ).snapshots(),
                                      builder: (context, snapshot) {
                                        favoriteData = snapshot.data?.size == 1;
                                        return Text(
                                          favoriteData ? 'Unfavorite'.tr(ko: '즐겨찾기 취소') : 'Favorite'.tr(ko: '즐겨찾기에'),
                                        );
                                      }),
                                ),
                                PopupMenuItem(
                                  value: 'report',
                                  child: Text('Report'.tr(ko: '신고하기')),
                                ),
                              ],
                              PopupMenuItem(
                                value: 'share',
                                child: Text('Share'.tr(ko: '공유하기')),
                              ),
                              if (isAdmin && !user.me)
                                PopupMenuItem(
                                  value: 'disable',
                                  child: Text(user.isDisabled ? 'Enable'.tr(ko: '활성화하기') : 'Disable'.tr(ko: '비활성화하기')),
                                ),
                              if (user.uid != myUid)
                                PopupMenuItem(
                                  value: 'block',
                                  child: MyDoc(builder: (my) {
                                    return Text(
                                      my.blockedUsers.contains(user.uid)
                                          ? 'Unblock'.tr(ko: '차단 해제됨')
                                          : 'Block'.tr(ko: '차단하기'),
                                    );
                                  }),
                                ),
                            ];
                          },
                          onSelected: (value) async {
                            switch (value) {
                              case 'follow':
                                FeedService.instance.follow(user.uid);
                                break;
                              case 'chat':
                                ChatService.instance.showChatRoom(context: context, user: user);
                                break;
                              case 'favorite':
                                toast(
                                  title: favoriteData ? tr.unfavorite : tr.favorite,
                                  message: favoriteData ? tr.unfavoriteMessage : tr.favoriteMessage,
                                );
                                await Favorite.toggle(otherUid: user.uid);

                                break;
                              case 'report':
                                if (!mounted) return;
                                ReportService.instance.showReportDialog(
                                  context: context,
                                  otherUid: user.uid,
                                );
                                break;
                              case 'disable':
                                user.isDisabled ? user.enable() : user.disable();
                                break;
                              case 'block':
                                await my?.block(user.uid);
                                // show block toast message when the user is blocked
                                if (my?.blockedUsers.contains(user.uid) == true) {
                                  toast(
                                    title: 'Blocked'.tr(ko: '차단됨'),
                                    message: 'You have blocked ${user.name}'.tr(ko: '${user.name}님을 차단했습니다'),
                                  );
                                } else {
                                  toast(
                                    title: 'Unblocked'.tr(ko: '차단 해제됨'),
                                    message: 'You have unblocked ${user.name}'.tr(ko: '${user.name}님을 차단 해제했습니다'),
                                  );
                                }
                                break;
                              case 'share':
                                final link = await ShareService.instance.dynamicLink(
                                  type: 'user',
                                  id: user.uid,
                                  title: "Click to see the profile of ${user.name}",
                                  description: "Athub Players and Coach Social Network.",
                                  imageUrl: user.photoUrl,
                                );
                                Share.share(link, subject: "${user.name} Profile");
                                break;
                              default:
                                break;
                            }
                          },
                        ),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: _bottomHeight,
                  padding: EdgeInsets.only(
                    left: _borderRadius,
                    right: _sidePadding - 20,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      UserProfileAvatar(
                        key: ValueKey(user.photoUrl),
                        user: user,
                        size: _avatarSize,
                        radius: 16,
                        backgroundColor: Theme.of(context).colorScheme.background,
                        borderColor: Theme.of(context).colorScheme.background,
                        borderWidth: _avatarBorderWidth,
                        delete: false,
                      ),
                      spaceSm,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Text(
                                    user.name,
                                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                                          color: hasStateImageUrl ? Colors.white : colorScheme.onPrimary,
                                        ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Database(
                                  path: 'likes/${user.uid}/$myUid',
                                  builder: (value, p) => IconButton(
                                    visualDensity: const VisualDensity(horizontal: 0, vertical: 0),
                                    padding: EdgeInsets.zero,
                                    onPressed: () => user.like(user.uid),
                                    icon: FaIcon(
                                      value == true ? FontAwesomeIcons.solidHeart : FontAwesomeIcons.lightHeart,
                                      size: 24,
                                      color: value == true
                                          ? Theme.of(context).colorScheme.tertiary.tone(50).saturation(isDark ? 60 : 50)
                                          : hasStateImageUrl
                                              ? Colors.white
                                              : colorScheme.onPrimary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            spaceXs,
                            spaceXxs,
                            RichText(
                              textAlign: TextAlign.left,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              text: TextSpan(
                                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                      color: Theme.of(context).colorScheme.onBackground.withAlpha(150),
                                    ),
                                children: [
                                  TextSpan(
                                    text: UserType.name[athlete.user.type] ?? '',
                                  ),
                                  if (athlete.user.type.isNotEmpty &&
                                      athlete.user.age != 0 &&
                                      athlete.user.birthYear != 0 &&
                                      athlete.user.gender.isNotEmpty)
                                    const TextSpan(
                                      text: ' ',
                                    ),
                                  TextSpan(
                                    text: athlete.user.age != 0 &&
                                            athlete.user.birthYear != 0 &&
                                            athlete.user.gender.isNotEmpty
                                        ? '${athlete.user.age}/${athlete.user.gender} '
                                        : '',
                                  ),
                                  // if user is athlete, should display the school level and school grade like "College 3rd"
                                  if (athlete.user.type == UserType.player &&
                                      athlete.schoolLevel != null &&
                                      athlete.schoolGrade != null)
                                    TextSpan(
                                      text:
                                          ' ${School.level[athlete.schoolLevel]!.displayName} ${School.grade[athlete.schoolGrade]}',
                                    ),
                                ],
                              ),
                            ),
                            spaceXs,
                            Text(
                              Sport.displayName[athlete.sport] ?? '',
                              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                    color: Theme.of(context).colorScheme.onBackground,
                                  ),
                            ),
                            // if user is player, show player positions
                            Padding(
                              padding: EdgeInsets.only(right: _borderRadius),
                              child: Text(
                                athlete.user.type == UserType.player && athlete.positions.isNotEmpty
                                    ? athlete.positionsToStringList.join(' * ')
                                    : '',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                      color: Theme.of(context).colorScheme.onBackground.withAlpha(150),
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      spaceXs,
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
