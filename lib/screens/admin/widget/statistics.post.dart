import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/global.dart';
import 'package:grc/screens/admin/widget/statistics.title_count.dart';
import 'package:grc/services/translation.service.dart';

class StatisticsPost extends StatelessWidget {
  const StatisticsPost({super.key});

  @override
  Widget build(BuildContext context) {
    return Database(
      path: 'posts',
      onWaiting: const Center(child: CircularProgressIndicator.adaptive()),
      builder: (posts, p) {
        int totalSeen = 0;
        int totalLikes = 0;

        if (posts != null && posts is Map) {
          for (String i in posts.keys) {
            if (posts[i]['seenBy'] != null && posts[i]['seenBy'] is Map) {
              totalSeen += (posts[i]['seenBy'] as Map).keys.length;
            }
            if (posts[i]['likedBy'] != null && posts[i]['likedBy'] is Map) {
              totalLikes += (posts[i]['likedBy'] as Map).keys.length;
            }
          }
        }

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Expanded(
                child: StatisticsTitleCount(
              title: 'No of post views'.tr(ko: '게시물 조회수'),
              count: totalSeen,
            )),
            spaceSm,
            Expanded(
                child: StatisticsTitleCount(
              title: 'No of post likes'.tr(ko: '게시물 좋아요'),
              count: totalLikes,
            )),
          ],
        );
      },
    );
  }
}
