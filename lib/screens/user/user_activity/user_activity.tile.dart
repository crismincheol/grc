import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/global.dart';
import 'package:grc/screens/user/user_activity/user_activity.tile_icon.dart';
import 'package:grc/screens/user/user_activity/user_activity.tile_subtitle.dart';

class UserActivityTile extends StatelessWidget {
  const UserActivityTile({
    super.key,
    required this.actor,
    required this.activity,
    // required this.message,
  });

  final User actor;
  final ActivityLog activity;
  // final Widget message;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: sm, vertical: xs),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          UserAvatar(
            uid: actor.uid,
            size: 60,
          ),
          spaceSm,
          Expanded(
            child: UserActivityTileSubtitle(activity: activity, actor: actor),
          ),
          spaceMd,
          Column(
            children: [
              ActivityTileIcon(activity: activity),
              DateTimeText(
                dateTime: activity.createdAt,
                type: DateTimeTextType.abbreviated,
                style: labelSmall,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
