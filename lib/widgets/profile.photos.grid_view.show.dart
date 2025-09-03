import 'package:cached_network_image/cached_network_image.dart';
import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/global.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/grc.video_player.dart';
// import 'package:grc/widgets/grc.video_player.dart';
import 'package:grc/widgets/page_padding.dart';

class ProfilePhotosGridViewShow extends StatelessWidget {
  const ProfilePhotosGridViewShow({
    super.key,
    required this.posts,
    this.isLoading = false,
    this.hasMore = false,
    this.onLoadMore,
  });

  final List<Post> posts;
  final bool isLoading;
  final bool hasMore;
  final void Function()? onLoadMore;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        spaceLg,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: GridView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 4,
              mainAxisSpacing: 4,
            ),
            itemCount: posts.length,
            itemBuilder: (context, index) {
              final post = posts[index];
              if (post.urls.isNotEmpty) {
                return InkWell(
                  onTap: () {
                    PostService.instance.showPostViewScreen(context: context, post: post);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.secondary.withAlpha(20),
                      borderRadius: BorderRadius.circular(sm),
                    ),
                    height: double.maxFinite,
                    width: double.maxFinite,
                    clipBehavior: Clip.hardEdge,
                    child: CachedNetworkImage(
                      imageUrl: post.urls.first,
                      fit: BoxFit.cover,
                      errorWidget: (context, url, error) => Container(color: colorScheme.primary),
                      placeholder: (context, url) => Container(color: colorScheme.background),
                    ),
                  ),
                );
              }
              if (post.videoUrl.isNotEmpty) {
                return InkWell(
                  onTap: () {
                    PostService.instance.showPostViewScreen(context: context, post: post);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.secondary.withAlpha(20),
                      borderRadius: BorderRadius.circular(sm),
                    ),
                    height: double.maxFinite,
                    width: double.maxFinite,
                    clipBehavior: Clip.hardEdge,
                    child: GrcVideoPlayer(
                      key: Key('post_profile_${post.videoUrl}'),
                      post.videoUrl,
                      networkPath: true,
                      fit: BoxFit.cover,
                      play: true,
                      enablePausePlayOnTap: false,
                    ),
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
        if (isLoading) ...[
          spaceMd,
          const PagePadding.sm(
            child: SizedBox(
              height: xl,
              child: Center(
                child: CircularProgressIndicator(),
              ),
            ),
          ),
        ],
        if (hasMore && onLoadMore != null) ...[
          spaceMd,
          PagePadding.sm(
            child: SizedBox(
              height: xl,
              child: Center(
                child: TextButton(
                  key: const Key('LoadMorePhotos'),
                  onPressed: () {
                    onLoadMore?.call();
                  },
                  child: Center(child: Text('Load More'.tr(ko: '더 보기'))),
                ),
              ),
            ),
          ),
        ],
        spaceXs,
      ],
    );
  }
}
