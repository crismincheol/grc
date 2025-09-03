import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/global.dart';
import 'package:grc/screens/admin/widget/statistics.count.dart';
import 'package:grc/services/translation.service.dart';

class StatisticsReport extends StatelessWidget {
  const StatisticsReport({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Expanded(
            child: StatisticsCount(
          title: 'Reports'.tr(ko: '신고'),
          query: reportCol,
        )),
        spaceSm,
        Expanded(
            child: StatisticsCount(
          title: 'User'.tr(ko: '사용자'),
          query: reportCol.where('type', isEqualTo: 'user'),
        )),
        spaceSm,
        Expanded(
            child: StatisticsCount(
          title: 'Post'.tr(ko: '게시물'),
          query: reportCol.where('type', isEqualTo: 'post'),
        )),
        spaceSm,
        Expanded(
            child: StatisticsCount(
          title: 'Comment'.tr(ko: '댓글'),
          query: reportCol.where('type', isEqualTo: 'comment'),
        )),
      ],
    );
  }
}
