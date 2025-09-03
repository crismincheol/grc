import 'package:firebase_ui_firestore/firebase_ui_firestore.dart';
import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/grc.appbar_title.dart';
import 'package:grc/widgets/list_card.dart';

class MyViewersScreen extends StatelessWidget {
  static const routeName = '/my_viewers';
  const MyViewersScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: GrcAppBarTitle(title: 'Profile Viewers List'.tr(ko: '프로필 조회자 목록')),
      ),
      body: FirestoreListView(
        query: profileViewHistoryCol.where('uid', isEqualTo: myUid).orderBy('lastViewdAt', descending: true),
        itemBuilder: (context, doc) {
          final viewer = Viewer.fromDocumentSnapshot(doc);
          return UserDoc(
            uid: viewer.seenBy,
            builder: (otherUser) {
              return UserCardListTile(user: otherUser);
            },
          );
        },
        errorBuilder: (context, error, stackTrace) => Text('Error; ${error.toString()}'),
      ),
    );
  }
}
