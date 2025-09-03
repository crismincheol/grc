import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/grc.appbar_title.dart';
import 'package:grc/widgets/list_card.dart';
import 'package:grc/widgets/no_result_display.dart';

class MyFollowersScreen extends StatelessWidget {
  static const routeName = '/my_followers';
  const MyFollowersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: GrcAppBarTitle(title: 'Followers'.tr(ko: '팔로워'))),
      body: MyDoc(builder: (user) {
        if (user.followers.isEmpty) {
          return NoResultDisplay(
            title: tr.noFollower.tr(ko: '팔로워 없음'),
            message: tr.noFollowerYet.tr(ko: '아직 팔로워가 없습니다.'),
          );
        } else {
          return ListView(
            children: user.followers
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
