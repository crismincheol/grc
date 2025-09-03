import 'package:flutter/material.dart';
import 'package:grc/global.dart';

class PagePadding extends StatelessWidget {
  const PagePadding({
    super.key,
    required this.child,
    this.padding,
  });

  const PagePadding.sm({
    super.key,
    required this.child,
  }) : padding = const EdgeInsets.symmetric(horizontal: pageSpaceSm);

  const PagePadding.md({
    super.key,
    required this.child,
  }) : padding = const EdgeInsets.symmetric(horizontal: pageSpaceMd);

  const PagePadding.lg({
    super.key,
    required this.child,
  }) : padding = const EdgeInsets.symmetric(horizontal: pageSpaceLg);

  const PagePadding.xl({
    super.key,
    required this.child,
  }) : padding = const EdgeInsets.symmetric(horizontal: pageSpaceXl);

  const PagePadding.xxl({
    super.key,
    required this.child,
  }) : padding = const EdgeInsets.symmetric(horizontal: pageSpaceXxl);

  final Widget child;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? const EdgeInsets.symmetric(horizontal: sm),
      child: child,
    );
  }
}
