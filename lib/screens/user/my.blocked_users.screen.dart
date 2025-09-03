import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/global.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/grc.appbar_title.dart';
import 'package:grc/widgets/list_card.dart';
import 'package:grc/widgets/no_result_display.dart';

class MyBlockedUsersScreen extends StatelessWidget {
  static const routeName = '/my_blocked_users';
  const MyBlockedUsersScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: GrcAppBarTitle(title: 'Blocked Users'.tr(ko: '차단한 사용자'))),
      body: MyDoc(builder: (user) {
        if (user.blockedUsers.isEmpty) {
          return NoResultDisplay(
            title: tr.noBlockedUser.tr(ko: '차단한 사용자 없음'),
            message: tr.noBlockedUserYet.tr(ko: '아직 차단한 사용자가 없습니다.'),
          );
        } else {
          return ListView(
            children: user.blockedUsers
                .map(
                  (otherUid) => UserDoc(
                    uid: otherUid,
                    builder: (otherUser) => UserCardListTile(
                      user: otherUser,
                      showBlocked: true,
                      trailingIconButton: spaceSm,
                      actionButton: ElevatedButton(
                        style: ButtonStyle(
                          padding: MaterialStateProperty.all(const EdgeInsets.all(0)),
                          visualDensity: VisualDensity.compact,
                        ),
                        onPressed: () => user.unblock(otherUid),
                        child: Text(
                          'Unblock',
                          style: Theme.of(context).textTheme.labelMedium!.copyWith(
                                color: Theme.of(context).colorScheme.onPrimary,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          );
        }
      }),
    );
  }
}
