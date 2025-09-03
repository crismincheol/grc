import 'package:cached_network_image/cached_network_image.dart';
import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/enums/school.dart';
import 'package:grc/enums/sport.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';

class UserGridTileCard extends StatelessWidget {
  UserGridTileCard({
    super.key,
    required this.athlete,
    required this.index,
  }) : user = athlete.user;

  final User user;
  final Athlete athlete;

  final int index;

  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Theme.of(context).colorScheme.onSurface.withAlpha(150),
      // shape: const RoundedRectangleBorder(
      //     // borderRadius: BorderRadius.circular(20),
      //     ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Theme.of(context).colorScheme.onSurface.withAlpha(150),
        // border: Border.all(color: Theme.of(context).colorScheme.onSurface.withAlpha(150)),
      ),
      clipBehavior: Clip.hardEdge,
      child: GestureDetector(
        onTap: () => UserService.instance.showPublicProfileScreen(context: context, user: user),
        child: Stack(
          children: [
            if (user.photoUrl.isNotEmpty)
              CachedNetworkImage(
                imageUrl: user.photoUrl,
                fit: BoxFit.cover,
                height: double.infinity,
                width: double.infinity,
              ),
            index.isOdd
                ? const GradientBox(
                    height: 80,
                  )
                : const GradientBox(),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: index.isOdd ? const GradientBox(height: 80) : const GradientBox(),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: sm, left: sm),
                    child: Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 4,
                      children: [
                        Text('${user.name}${user.uid == myUid ? " (You)" : ""}',
                            style: Theme.of(context).textTheme.labelMedium!.copyWith(color: Colors.white)),
                        if (user.type == 'player')
                          Text(
                            '${user.age ?? ''}${user.age != null && athlete.schoolLevel != null ? ' | ' : ''}${School.level[athlete.schoolLevel]?.displayName ?? ''}${athlete.schoolGrade != null ? ' - ${athlete.schoolGrade}' : ""}',
                            style: Theme.of(context).textTheme.labelSmall!.copyWith(color: Colors.white, fontSize: 10),
                          ),
                        if (user.type == 'coach')
                          if (athlete.city != null)
                            Text(
                              athlete.city!,
                              style: Theme.of(context).textTheme.labelSmall!.copyWith(color: Colors.white),
                            ),
                      ],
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
                          path: 'likes/${user.uid}',
                          builder: (value, p) {
                            final Map<dynamic, dynamic>? likeData = value;
                            return IconButton(
                              visualDensity: VisualDensity.compact,
                              padding: EdgeInsets.zero,
                              onPressed: () {
                                my!.like(user.uid);
                              },
                              icon: Stack(
                                children: [
                                  likeData?.containsKey(myUid) ?? false
                                      ? const FaIcon(FontAwesomeIcons.solidHeart, color: Colors.red, size: 20)
                                      : const FaIcon(FontAwesomeIcons.lightHeart, color: Colors.white, size: 20),
                                  Positioned(
                                    top: 4.25,
                                    right: 0,
                                    left: 0,
                                    child: Text(
                                      likeData?.length != null ? likeData!.length.toString() : '',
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
                            icon: const FaIcon(FontAwesomeIcons.lightComment, color: Colors.white, size: 19),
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
                                color: my.followings.contains(user.uid) ? Colors.red : Colors.white,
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
                  if (athlete.sport != null)
                    Text(Sport.displayName[athlete.sport]!.toUpperCase(),
                        style: Theme.of(context).textTheme.labelSmall!.copyWith(color: Colors.white, fontSize: 10)),
                  user.type == 'player'
                      ? Wrap(
                          children: athlete.positions.isNotEmpty
                              ? athlete.positions.map<Widget>((e) {
                                  if (athlete.positions.last == e) {
                                    return Text(
                                      (Sport.positionName[e] ?? '').toUpperCase(),
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall!
                                          .copyWith(color: Colors.white, fontSize: 10),
                                    );
                                  } else {
                                    return Text(
                                      '${(Sport.positionName[e] ?? '').toUpperCase()} | ',
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall!
                                          .copyWith(color: Colors.white, fontSize: 10),
                                    );
                                  }
                                }).toList()
                              : [])
                      : Text(
                          athlete.coachPosition != null
                              ? (Sport.coachPositionName[athlete.coachPosition] ?? '').toUpperCase()
                              : '',
                          style: const TextStyle(color: Colors.white, fontSize: 10)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
