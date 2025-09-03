import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/global.dart';
import 'package:grc/screens/feed/widgets/feed.list.post_card.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/page_padding.dart';

class ProfilePostsColumnViewShow extends StatelessWidget {
  const ProfilePostsColumnViewShow({
    super.key,
    required this.posts,
    this.hasMore = false,
    this.isLoading = false,
    this.onLoadMore,
  });

  final bool hasMore;
  final bool isLoading;
  final void Function()? onLoadMore;

  final List<Post> posts;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ...posts.map((e) => FeedListPostCard(
              post: e,
              noOfCommentLimit: 5,
              onTap: (post) => PostService.instance.showPostViewScreen(context: context, post: post),
            )),
        if (isLoading) ...[
          const Divider(thickness: 0.7),
          spaceMd,
          const PagePadding.sm(
            child: SizedBox(
              height: xl,
              child: Center(child: CircularProgressIndicator()),
            ),
          ),
          spaceMd,
        ],
        if (hasMore && onLoadMore != null) ...[
          const Divider(thickness: 0.7),
          spaceMd,
          PagePadding.sm(
            child: SizedBox(
              height: xl,
              child: Center(
                child: TextButton(
                  key: const Key('LoadMorePosts'),
                  onPressed: () => onLoadMore?.call(),
                  child: Center(child: Text('Load More Posts'.tr(ko: '더 보기'))),
                ),
              ),
            ),
          ),
          spaceMd,
        ],
        const SafeArea(
          top: false,
          child: spaceXs,
        ),
      ],
    );
  }
}
