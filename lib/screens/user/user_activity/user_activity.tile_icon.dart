import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';

class ActivityTileIcon extends StatelessWidget {
  const ActivityTileIcon({super.key, required this.activity});
  final ActivityLog activity;

  @override
  Widget build(BuildContext context) {
    if (activity.action == Log.user.like) {
      if (activity.type == Log.type.post) {
        return Stack(
          children: [
            const SizedBox(width: 25, child: FaIcon(FontAwesomeIcons.thinImage)),
            Positioned(
              bottom: 0,
              right: 0,
              child: FaIcon(
                FontAwesomeIcons.solidThumbsUp,
                size: 12,
                color: primary,
              ),
            ),
          ],
        );
      } else if (activity.type == Log.type.comment) {
        return Stack(
          children: [
            const SizedBox(
              width: 25,
              child: FaIcon(
                FontAwesomeIcons.thinComment,
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: FaIcon(
                FontAwesomeIcons.solidThumbsUp,
                size: 12,
                color: primary,
              ),
            ),
          ],
        );
      } else if (activity.type == Log.type.user) {
        return Stack(
          children: [
            const SizedBox(width: 25, child: FaIcon(FontAwesomeIcons.thinUser)),
            Positioned(
              bottom: 0,
              right: 0,
              child: FaIcon(
                FontAwesomeIcons.solidThumbsUp,
                size: 12,
                color: primary,
              ),
            ),
          ],
        );
      }
    } else if (activity.action == Log.user.follow) {
      return const FaIcon(
        FontAwesomeIcons.thinLeafHeart,
      );
    } else if (activity.action == Log.user.viewProfile) {
      return const FaIcon(
        FontAwesomeIcons.thinArrowUp19,
      );
    }

    return const SizedBox();
  }
}
