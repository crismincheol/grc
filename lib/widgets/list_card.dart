import 'package:auto_size_text/auto_size_text.dart';
import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';
import 'package:grc/services/translation.service.dart';

class UserCardListTile extends StatelessWidget {
  const UserCardListTile({
    super.key,
    required this.user,
    this.showBlocked = false,
    this.actionButton,
    this.trailingIconButton,
  });

  final User user;
  final bool showBlocked;
  final Widget? actionButton;
  final Widget? trailingIconButton;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: sm, vertical: xs),
      child: profileCard(context),
    );
  }

  // to be check wich on is better
  Widget profileCard(BuildContext context) {
    return InkWell(
      onTap: () => UserService.instance.showPublicProfileScreen(context: context, uid: user.uid),
      child: Container(
        decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.secondary.withAlpha(20), borderRadius: BorderRadius.circular(6)),
        child: Row(
          children: [
            UserAvatar(
              showBlocked: showBlocked,
              user: user,
              size: 70,
              radius: sm - 3,
            ),
            spaceSm,
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                UserText(
                  key: Key("displayName_${user.uid}"),
                  field: "name",
                  user: user,
                  maxLines: 1,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Wrap(
                  spacing: xs,
                  children: [
                    AutoSizeText(
                      ' ${user.followers.length} ${'followers'.tr(ko: '팔로워')}',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: Theme.of(context).colorScheme.secondary,
                            fontWeight: FontWeight.w400,
                          ),
                    ),
                    AutoSizeText(
                      '${user.followings.length} ${'followings'.tr(ko: '팔로잉')}',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: Theme.of(context).colorScheme.secondary,
                            fontWeight: FontWeight.w400,
                          ),
                    ),
                  ],
                ),
              ]),
            ),
            MyDoc(
              builder: (my) => SizedBox(
                width: 90,
                child: Padding(
                  padding: const EdgeInsets.only(left: xxs),
                  child: actionButton ??
                      ElevatedButton(
                        style: ButtonStyle(
                          padding: MaterialStateProperty.all(const EdgeInsets.all(0)),
                          visualDensity: VisualDensity.compact,
                        ),
                        onPressed: () async {
                          await FeedService.instance.follow(user.uid);
                        },
                        child: Text(
                          my.followings.contains(user.uid) ? "Unfollow".tr(ko: '언팔로우') : "Follow".tr(ko: '팔로우'),
                          style: Theme.of(context).textTheme.labelMedium!.copyWith(
                                color: Theme.of(context).colorScheme.onPrimary,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                      ),
                ),
              ),
            ),
            trailingIconButton ??
                IconButton(
                  onPressed: () {
                    ChatService.instance.showChatRoom(
                      context: context,
                      user: user,
                    );
                  },
                  icon: FaIcon(
                    FontAwesomeIcons.commentDots,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  style: ButtonStyle(padding: MaterialStateProperty.all(const EdgeInsets.all(0))),
                ),
          ],
        ),
      ),
    );
  }
}
