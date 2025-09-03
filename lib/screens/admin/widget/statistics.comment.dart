import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/screens/admin/widget/statistics.title_count.dart';
import 'package:grc/services/translation.service.dart';

class StatisticsComment extends StatelessWidget {
  const StatisticsComment({super.key});

  @override
  Widget build(BuildContext context) {
    return Database(
      path: 'comments',
      onWaiting: const Center(child: CircularProgressIndicator.adaptive()),
      builder: (comments, p) {
        int totalLikes = 0;

        if (comments != null && comments is Map) {
          for (String i in comments.keys) {
            if (comments[i]['likedBy'] != null && comments[i]['likedBy'] is Map) {
              totalLikes += (comments[i] as Map).keys.length;
            }
          }
        }

        return StatisticsTitleCount(
          title: 'No of comment likes'.tr(ko: '댓글 좋아요'),
          count: totalLikes,
        );
      },
    );
  }
}
