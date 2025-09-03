import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:firebase_ui_firestore/firebase_ui_firestore.dart';
import 'package:grc/services/translation.service.dart';

class AdminCommentListScreen extends StatefulWidget {
  static const String routeName = '/AdminCommentList';
  const AdminCommentListScreen({super.key});

  @override
  State<AdminCommentListScreen> createState() => _AdminCommentListScreenState();
}

class _AdminCommentListScreenState extends State<AdminCommentListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          key: const Key('AdminCommentListBackButton'),
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text('Admin Comment List'.tr(ko: '댓글 관리')),
      ),
      body: FirestoreListView(
        query: Comment.col.orderBy('createdAt', descending: true),
        itemBuilder: (context, snapshot) {
          final comment = Comment.fromDocumentSnapshot(snapshot);

          return PostDoc(
            postId: comment.postId,
            onLoading: const Center(
              child: SizedBox(
                width: 150,
                height: 150,
                child: CircularProgressIndicator(),
              ),
            ),
            builder: (Post post) {
              return PostCard(
                color: Theme.of(context).colorScheme.onBackground.withOpacity(0.05),
                post: post,
                customActionsBuilder: (context, post) => SizedBox.fromSize(),
                customMainContentBuilder: (context, post) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      /// post titile
                      if (post.title.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.fromLTRB(sizeSm, sizeSm, sizeSm, 0),
                          child: Text(
                            post.title,
                            style: Theme.of(context).textTheme.titleMedium!.copyWith(overflow: TextOverflow.ellipsis),
                            maxLines: 1,
                          ),
                        ),

                      /// post content
                      if (post.content.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.all(sizeSm),
                          child: Text(
                            post.content,
                            style: Theme.of(context).textTheme.bodyMedium!.copyWith(overflow: TextOverflow.ellipsis),
                            maxLines: 2,
                          ),
                        ),
                    ],
                  );
                },
                customFooterBuilder: (context, post) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 4.0),
                        child: Row(
                          children: [
                            TextButton(
                              key: const Key('PostCardShowMoreCommentsButton'),
                              onPressed: () {
                                CommentService.instance.showCommentListBottomSheet(context, post);
                              },
                              child: Text(tr.showMoreComments.replaceAll("#no", post.noOfComments.toString())),
                            ),
                          ],
                        ),
                      ),
                      // list of comment

                      CommentOneLineListTile(
                        key: ValueKey(comment.id),
                        fixedDepth: 2,
                        post: post,
                        comment: comment,
                        onTapContent: () => CommentService.instance.showCommentListBottomSheet(context, post),
                      ),
                    ],
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
