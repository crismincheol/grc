import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/global.dart';
import 'package:grc/screens/admin/widget/Statistics.like.dart';
import 'package:grc/screens/admin/widget/statistics.comment.dart';
import 'package:grc/screens/admin/widget/statistics.forum.dart';
import 'package:grc/screens/admin/widget/statistics.post.dart';
import 'package:grc/screens/admin/widget/statistics.report.dart';
import 'package:grc/screens/admin/widget/statistics.user.dart';
import 'package:grc/services/translation.service.dart';

class AdminStatisticsScreen extends StatelessWidget {
  static const String routeName = '/AdminStatistics';
  const AdminStatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          key: const Key('AdminStatisticsBackButton'),
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text('AdminStatistics'),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: sizeSm),
        children: [
          spaceSm,
          Text(
            'User'.tr(ko: '사용자'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          spaceXxs,
          const StatisticsUser(),
          spaceSm,
          Text(
            'Forum'.tr(ko: '포럼'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const StatisticsForum(),
          spaceSm,
          const StatisticsPost(),
          spaceSm,
          const StatisticsComment(),
          spaceSm,
          Text(
            'Report'.tr(ko: '신고'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          spaceXxs,
          const StatisticsReport(),
          spaceSm,
          const StatisticsUserLike(),
          spaceXxxl,
        ],
      ),
    );
  }
}
