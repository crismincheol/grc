import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_ui_firestore/firebase_ui_firestore.dart';
import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/screens/user/user_activity/user_activity.tile.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/grc.appbar_title.dart';

class UserActivityScreen extends StatefulWidget {
  const UserActivityScreen({super.key});

  static const routeName = '/activity_screen';

  @override
  State<UserActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<UserActivityScreen> {
  get query {
    Query q = activityLogCol;
    q = q.where(Filter.or(Filter('uid', isEqualTo: my!.uid), Filter('otherUid', isEqualTo: my!.uid)));
    q = q.where('action', whereIn: [Log.user.viewProfile, Log.user.like, Log.user.follow]);

    q = q.orderBy('createdAt', descending: true);

    return q;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: GrcAppBarTitle(title: 'Activity Log'.tr(ko: '활동 로그')),
      ),
      body: FirestoreListView(
        pageSize: 20,
        query: query,
        itemExtent: 86,
        itemBuilder: (context, snapshot) {
          final activity = ActivityLog.fromDocumentSnapshot(snapshot);
          return Column(
            children: [
              UserDoc(
                onLoading: const SizedBox.shrink(),
                uid: activity.uid,
                builder: (actor) {
                  return UserActivityTile(
                    actor: actor,
                    activity: activity,
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
