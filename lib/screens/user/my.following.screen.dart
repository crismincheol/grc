import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/grc.appbar_title.dart';
import 'package:grc/widgets/list_card.dart';
import 'package:grc/widgets/no_result_display.dart';

class MyFollowingScreen extends StatelessWidget {
  static const routeName = '/my_following';
  const MyFollowingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: GrcAppBarTitle(title: 'Followings'.tr(ko: '팔로잉'))),
      body: MyDoc(builder: (user) {
        if (user.followings.isEmpty) {
          return NoResultDisplay(
            title: tr.noFollowing,
            message: tr.noFollowingYet,
          );
        } else {
          return ListView(
            children: user.followings
                .map(
                  (otherUid) => UserDoc(
                    uid: otherUid,
                    builder: (user) => UserCardListTile(user: user),
                  ),
                )
                .toList(),
          );
        }
      }),
    );
  }
}
