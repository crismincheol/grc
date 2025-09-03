import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/global.dart';
import 'package:grc/services/translation.service.dart';

class AdminBackfillScreen extends StatefulWidget {
  static const String routeName = '/AdminBackfill';
  const AdminBackfillScreen({super.key});

  @override
  State<AdminBackfillScreen> createState() => _AdminBackfillScreenState();
}

class _AdminBackfillScreenState extends State<AdminBackfillScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('AdminBackfill'.tr(ko: '백필')),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(tr.adminBackFillWarning.tr(ko: '백필은 기존 데이터를 모두 삭제하고 새로운 데이터로 채웁니다.')),
            spaceMd,
            Center(
              child: ElevatedButton(
                onPressed: () async {
                  final re = await confirm(
                      context: context,
                      title: 'Backfill'.tr(ko: '백필'),
                      message: 'Do you want to backfill?'.tr(ko: '백필 하시겠습니까?'));
                  if (re != true) return;

                  dog('Confirm backfill. Start backfilling...');

                  /// Delete existing data from supabase
                  await supabase.from('grc').delete().neq('id', '0');

                  /// Refill data from firebase (user, post, comment) into supabase.

                  // user
                  final userSnapshot = await userCol.get();
                  List<Future> futures = [];
                  for (final userDoc in userSnapshot.docs) {
                    final user = User.fromDocumentSnapshot(userDoc);
                    final data = {
                      'id': user.uid,
                      'createdAt': user.createdAt.toString(),
                      'type': 'user',
                      'name': user.name,
                      'uid': user.uid,
                    };
                    futures.add(supabase.from('grc').insert(data));
                  }
                  await Future.wait(futures);

                  // post
                  final postSnapshot = await postCol.get();
                  futures = [];
                  for (final postDoc in postSnapshot.docs) {
                    final post = Post.fromDocumentSnapshot(postDoc);
                    final data = {
                      'id': post.id,
                      'createdAt': post.createdAt.toString(),
                      'type': 'post',
                      'uid': post.uid,
                      'title': post.title,
                      'content': post.content,
                      'category': post.categoryId,
                    };
                    futures.add(supabase.from('grc').insert(data));
                  }
                  await Future.wait(futures);

                  // comment
                  final commentSnapshot = await commentCol.get();
                  futures = [];
                  for (final commentDoc in commentSnapshot.docs) {
                    final comment = Comment.fromDocumentSnapshot(commentDoc);
                    final data = {
                      'id': comment.id,
                      'createdAt': comment.createdAt.toString(),
                      'type': 'comment',
                      'uid': comment.uid,
                      'content': comment.content,
                    };
                    futures.add(supabase.from('grc').insert(data));
                  }

                  await Future.wait(futures);

                  toast(title: 'Complete'.tr(ko: '완료'), message: 'Backfil complete.'.tr(ko: '백필 완료'));
                },
                child: Text("AdminBackfill".tr(ko: '백필')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
