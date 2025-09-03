import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/enums/sport.dart';
import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';

String get genderAge => my?.age != null && my?.gender != null
    ? '${my!.age.toString()}/${my!.gender.toString()}'
    : my?.gender.toString() ?? my?.age.toString() ?? '';

class RowUserInfo extends StatelessWidget {
  const RowUserInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return UserDocReady(builder: (user) {
      final athlete = Athlete.fromUser(user);
      return Stack(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(vertical: 2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(width: profileImageSize / 2),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(md, xs, sm, xs),
                    height: profileImageSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.circular(29),
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: profileImageSize / 2 + xs,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  user.getDisplayName,
                                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                                        color: Theme.of(context).colorScheme.onPrimary,
                                      ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              if (user.gender.isNotEmpty && my?.age != null)
                                Padding(
                                  padding: const EdgeInsets.only(left: sm, right: md),
                                  child: Text(
                                    genderAge,
                                    style: Theme.of(context).textTheme.titleMedium!.copyWith(
                                          color: Theme.of(context).colorScheme.onPrimary,
                                        ),
                                  ),
                                ),
                            ],
                          ),
                          spaceXxs,
                          SizedBox(
                            width: MediaQuery.of(context).size.width * 0.5,
                            child: Text(
                              user.type == 'coach'
                                  ? "${Sport.displayName[athlete.sport] ?? ''} - ${athlete.coachPosition} Coach"
                                      .toUpperCase()
                                  : "${Sport.displayName[athlete.sport] ?? ''} - ${athlete.positionsToString}"
                                      .toUpperCase(),
                              style: Theme.of(context).textTheme.labelSmall!.copyWith(
                                    color: Theme.of(context).colorScheme.onPrimary,
                                  ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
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
      );
    });
  }
}
