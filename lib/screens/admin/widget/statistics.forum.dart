import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/global.dart';
import 'package:grc/screens/admin/widget/statistics.count.dart';
import 'package:grc/services/translation.service.dart';

class StatisticsForum extends StatelessWidget {
  const StatisticsForum({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Expanded(
            child: StatisticsCount(
          title: 'No of Posts'.tr(ko: '게시물 수'),
          query: postCol,
        )),
        spaceSm,
        Expanded(
            child: StatisticsCount(
          title: 'No of Comments'.tr(ko: '댓글 수'),
          query: commentCol,
        )),
      ],
    );
  }
}
