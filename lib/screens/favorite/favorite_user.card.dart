import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';

class FavoriteUserCard extends StatelessWidget {
  const FavoriteUserCard({super.key, required this.user});
  final User user;

  @override
  Widget build(BuildContext context) {
    final athlete = Athlete.fromUser(user);
    return Padding(
      padding: const EdgeInsets.only(left: sm),
      child: InkWell(
        onTap: () => UserService.instance
            .showPublicProfileScreen(context: context, uid: user.uid),
        child: Stack(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(
                    width: profileImageSize / 2 + xs,
                  ),
                  Expanded(
                    child: Stack(
                      children: [
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.fromLTRB(md, xs, sm, xs),
                          height: profileImageSize,
                          decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            borderRadius: BorderRadius.circular(29),
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                              left: md,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: 120,
                                  child: Text(
                                    user.getDisplayName,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium!
                                        .copyWith(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onPrimary,
                                        ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Text(
                                  athlete.sport == null
                                      ? ''
                                      : '${athlete.sport} - ${athlete.positionsToString}'
                                          .toUpperCase(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall!
                                      .copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onPrimary,
                                      ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          top: -5,
                          right: 15,
                          child: FavoriteButton(
                            padding: EdgeInsets.zero,
                            visualDensity: VisualDensity.compact,
                            otherUid: user.uid,
                            builder: (re) => FaIcon(
                              re
                                  ? FontAwesomeIcons.solidBookmark
                                  : FontAwesomeIcons.bookmark,
                              color: re ? Colors.yellow : Colors.white,
                              size: 30,
                            ),
                            onChanged: (re) => toast(
                              title: re ? tr.favorite : tr.unfavorite,
                              message: re
                                  ? tr.favoriteMessage
                                  : tr.unfavoriteMessage,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            ClipOval(
              child: Container(
                height: 94,
                width: 94,
                color: Theme.of(context).colorScheme.background,
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 2),
              child: UserAvatar(
                user: user,
                size: profileImageSize,
                radius: profileImageSize / 2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
