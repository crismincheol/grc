import 'package:auto_size_text/auto_size_text.dart';
import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/global.dart';

class StatisticsTitleCount extends StatelessWidget {
  const StatisticsTitleCount({super.key, required this.title, this.count});
  final String title;
  final int? count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: sm),
      decoration: BoxDecoration(
        color: Theme.of(FireFlutterService.instance.context)
            .colorScheme
            .onBackground
            .withAlpha(20),
        borderRadius: const BorderRadius.all(Radius.circular(20)),
        border: Border.all(
          color: Theme.of(FireFlutterService.instance.context)
              .colorScheme
              .primary
              .tone(70),
          width: 1.3,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AutoSizeText(
            (count ?? 0).toString(),
            style: Theme.of(FireFlutterService.instance.context)
                .textTheme
                .displaySmall!
                .copyWith(fontSize: 30),
            maxLines: 1,
          ),
          Text(
            title,
            style: Theme.of(FireFlutterService.instance.context)
                .textTheme
                .labelSmall
                ?.copyWith(
                  fontSize: 10,
                  fontWeight: FontWeight.w300,
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
