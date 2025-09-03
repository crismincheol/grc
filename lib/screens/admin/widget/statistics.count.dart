import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:grc/screens/admin/widget/statistics.title_count.dart';

class StatisticsCount extends StatelessWidget {
  const StatisticsCount({super.key, required this.title, required this.query});
  final String title;
  final Query query;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: query.count().get().then((res) => res.count),
      builder: (_, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator.adaptive());
        }
        if (snapshot.hasError) {
          return Text('Error; ${snapshot.error.toString()}');
        }

        return StatisticsTitleCount(title: title, count: snapshot.data);
      },
    );
  }
}
