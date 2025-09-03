import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/global.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/list_card.dart';

class ProfileFollowersFollowingLikers extends StatelessWidget {
  const ProfileFollowersFollowingLikers({
    super.key,
    required this.user,
  });

  final User user;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        InkWell(
          onTap: () {
            _showUserList(context, user.followers, title: 'Followers'.tr(ko: '팔로워'));
          },
          child: Container(
            constraints: const BoxConstraints(minWidth: 100),
            child: Column(
              children: [
                spaceXs,
                Text(user.followers.length.toString()),
                Text('Followers'.tr(ko: '팔로워'), style: Theme.of(context).textTheme.labelSmall),
                spaceXs,
              ],
            ),
          ),
        ),
        InkWell(
          onTap: () {
            _showUserList(context, user.followings, title: 'Following'.tr(ko: '팔로잉'));
          },
          child: Container(
            constraints: const BoxConstraints(minWidth: 100),
            child: Column(
              children: [
                spaceXs,
                Text(user.followings.length.toString()),
                Text('Following'.tr(ko: '팔로잉'), style: Theme.of(context).textTheme.labelSmall),
                spaceXs,
              ],
            ),
          ),
        ),
        Database(
          path: 'likes/${user.uid}',
          builder: (value, p) => InkWell(
            onTap: () {
              if (value == null) return;
              _showUserList(
                context,
                (Map<String, bool>.from(value).entries.map((e) => e.key).toList()),
                title: 'Likers'.tr(ko: '좋아요'),
              );
            },
            child: Container(
              constraints: const BoxConstraints(minWidth: 100),
              child: Column(
                children: [
                  spaceXs,
                  Text(value == null ? '0' : value.length.toString()),
                  Text('Likers'.tr(ko: '좋아요'), style: Theme.of(context).textTheme.labelSmall),
                  spaceXs,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _showUserList(BuildContext context, List<String> uids, {String? title}) {
    showGeneralDialog(
      context: context,
      // Should we separate?
      pageBuilder: (context, _, __) => Scaffold(
        appBar: AppBar(
          title: Text(title ?? 'Users'),
        ),
        body: ListView.builder(
          itemCount: uids.length,
          itemBuilder: (context, index) {
            return UserDoc(
              uid: uids[index],
              builder: (user) {
                return UserCardListTile(user: user);
              },
            );
          },
        ),
      ),
    );
  }
}
