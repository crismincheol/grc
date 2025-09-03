import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/grc.appbar_title.dart';
import 'package:grc/widgets/list_card.dart';
import 'package:grc/widgets/no_result_display.dart';

class MyLikersScreen extends StatelessWidget {
  static const routeName = '/my_likers';
  const MyLikersScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: GrcAppBarTitle(title: 'Who liked me'.tr(ko: "나를 좋아한 사람")),
      ),
      body: MyDoc(builder: (user) {
        return Database(
          path: 'likes/${user.uid}',
          builder: (value, p) {
            final likers =
                Map<String, bool?>.from(value ?? {}).entries.where((e) => e.value == true).map((e) => e.key).toList();
            if (likers.isEmpty) {
              return NoResultDisplay(
                title: 'No Likers Yet'.tr(ko: '아직 좋아요를 받은 유저가 없습니다.'),
                message: 'Interact and follow other users to get more likers.'
                    .tr(ko: '아직 좋아요를 받은 유저가 없습니다. 다른 유저와 상호작용하고 팔로우 하세요.'),
              );
            } else {
              return ListView(
                children: likers
                    .map(
                      (otherUid) => UserDoc(
                        uid: otherUid,
                        builder: (user) => UserCardListTile(user: user),
                      ),
                    )
                    .toList(),
              );
            }
          },
        );
      }),
    );
  }
}
