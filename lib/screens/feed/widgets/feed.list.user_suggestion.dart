import 'package:flutter/material.dart';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:fireflutter/fireflutter.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';

class FeedListUserSuggestion extends StatelessWidget {
  const FeedListUserSuggestion({super.key, this.myAthleteData});

  final Athlete? myAthleteData;

  @override
  Widget build(BuildContext context) {
    // UI Design later
    return SizedBox(
      height: 100,
      child: UserListView(
        exemptedUsers: [(myUid ?? ''), ...?myAthleteData?.user.followings],
        // Query must be based on activity of the user
        scrollDirection: Axis.horizontal,
        separatorBuilder: (index) => const SizedBox(width: sizeSm),
        itemBuilder: (user, index) {
          return Container(
            width: 100,
            margin: index == 0 ? const EdgeInsets.only(left: sizeSm) : null,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => UserService.instance
                  .showPublicProfileScreen(context: context, uid: user.uid),
              child: Card(
                color: Theme.of(context).colorScheme.onSurface.withAlpha(150),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(32),
                ),
                clipBehavior: Clip.hardEdge,
                margin: EdgeInsets.zero,
                child: Stack(
                  children: [
                    if (user.photoUrl.isNotEmpty)
                      CachedNetworkImage(
                        imageUrl: user.photoUrl,
                        fit: BoxFit.cover,
                        height: double.infinity,
                        width: double.infinity,
                      ),
                    // Follow button
                    if (myAthleteData?.user.followings.contains(user.uid) !=
                        true)
                      Positioned(
                        bottom: xxxs,
                        right: xxxs,
                        child: MyDoc(
                          builder: (my) => IconButton(
                            icon: FaIcon(
                              FontAwesomeIcons.plus,
                              color: colorScheme.onBackground,
                              size: 14,
                            ),
                            style: IconButton.styleFrom(
                              minimumSize: const Size(30, 30),
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(32),
                              ),
                              side: BorderSide(
                                color: colorScheme.background,
                                width: 1.5,
                              ),
                              visualDensity: VisualDensity.compact,
                              padding: EdgeInsets.zero,
                              backgroundColor:
                                  colorScheme.background.withAlpha(150),
                              // backgroundColor: Colors.red,
                            ),
                            onPressed: () async {
                              await FeedService.instance.follow(user.uid);
                            },
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
