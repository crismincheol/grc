import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/screens/admin/widget/statistics.title_count.dart';
import 'package:grc/services/translation.service.dart';

class StatisticsUserLike extends StatelessWidget {
  const StatisticsUserLike({super.key});

  @override
  Widget build(BuildContext context) {
    return Database(
      path: 'likes',
      onWaiting: const Center(child: CircularProgressIndicator.adaptive()),
      builder: (likes, p) {
        int total = 0;
        if (likes != null && likes is Map) {
          for (String i in likes.keys) {
            total += (likes[i] as Map).keys.length;
          }
        }
        return StatisticsTitleCount(
          title: 'No of user likes'.tr(ko: '사용자 좋아요'),
          count: total,
        );
      },
    );
  }
}
