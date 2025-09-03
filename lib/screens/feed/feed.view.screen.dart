import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/global.dart';
import 'package:grc/widgets/comment.list_tile.dart';

class FeedViewScreen extends StatefulWidget {
  const FeedViewScreen({
    super.key,
    this.post,
    this.postId,
  });

  final Post? post;
  final String? postId;

  @override
  State<FeedViewScreen> createState() => _FeedViewScreenState();
}

class _FeedViewScreenState extends State<FeedViewScreen> {
  Post? _post;
  get post => _post!;

  @override
  void initState() {
    super.initState();
    init();
  }

  init() async {
    // init post
    if (widget.post != null) {
      _post = widget.post;
    } else {
      _post = await PostService.instance.get(widget.postId!);
      setState(() {});
    }

    // listen for update.
    // This is for updating the post when it is edited without flickering.
    Post.doc(post.id).snapshots().listen((event) {
      _post = Post.fromDocumentSnapshot(event);
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: PostViewTitle(post: _post),
        actions: PostService.instance.postViewActions(context: context, post: _post),
      ),
      body: _post == null
          ? const CircularProgressIndicator.adaptive()
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PostViewTitle(post: _post),

                  // user avatar
                  Padding(
                    padding: const EdgeInsets.only(left: sm, right: sm, top: sm),
                    child: Row(
                      children: [
                        UserAvatar(
                          size: 40,
                          radius: 20,
                          uid: post!.uid,
                          key: ValueKey(post!.uid),
                          onTap: () => UserService.instance.showPublicProfileScreen(context: context, uid: post!.uid),
                        ),
                        spaceXs,
                        // UserDisplayName(uid: post!.uid),
                        UserText(
                          uid: post!.uid,
                          field: 'name',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        UserDoc(
                          uid: post.uid,
                          builder: (user) => Text(
                            user.name,
                            style: titleMedium,
                          ),
                        ),
                        const Spacer(),
                        DateTimeText(
                          dateTime: post!.createdAt,
                          type: DateTimeTextType.short,
                        ),
                      ],
                    ),
                  ),
                  PostViewContent(post: _post),
                  YouTube(youtubeId: post.youtubeId, autoPlay: true),

                  const Divider(),
                  if (post.urls.isNotEmpty) ...post.urls.map((e) => DisplayMedia(url: e)).toList(),

                  //
                  PostService.instance.customize.postViewButtonBuilder?.call(_post) ??
                      PostViewButtons(post: _post, middle: const []),
                  const Divider(),
                  CommentListView(
                    post: post,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, comment) {
                      return GRCCommentListTile(post: post, comment: comment);
                    },
                    blockedBuilder: (context, comment) {
                      return const Text('Blocked');
                    },
                  ),
                ],
              ),
            ),
    );
  }
}
