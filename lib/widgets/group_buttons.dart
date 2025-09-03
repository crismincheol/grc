import 'package:flutter/material.dart';
import 'package:grc/global.dart';
import 'package:intl/intl.dart';

class GroupButtons extends StatelessWidget {
  const GroupButtons({
    super.key,
    this.margin,
    this.padding,
    required this.values,
    this.displayNames,
    required this.groupValue,
    required this.onTap,
    this.runSpacing = 0,
    this.letterSpacing,
    this.fontSize,
    this.isWrap = false,
    this.tail,
    this.height = 50,
    this.spacing = 0,
  });

  final EdgeInsets? margin;
  final EdgeInsets? padding;

  final List<String> values;
  final Map<String, String>? displayNames;
  final String? groupValue;
  final Function(String value) onTap;
  final double runSpacing;
  final double? letterSpacing;
  final double? fontSize;
  final bool isWrap;
  final Widget? tail;
  final double height;
  final double spacing;

  const GroupButtons.wrap({
    super.key,
    this.margin,
    this.padding,
    required this.values,
    this.displayNames,
    required this.groupValue,
    required this.onTap,
    this.runSpacing = 0,
    this.letterSpacing,
    this.fontSize,
    this.tail,
    this.height = 50,
    this.spacing = 0,
  }) : isWrap = true;

  @override
  Widget build(BuildContext context) {
    // This SingleChildScrollView is for horizontal scroll
    // in case that the screen width is not enough to show all the buttons.
    // Automatically, it will not scroll if it doesn't need to.
    return isWrap
        ? Container(
            margin: margin,
            child: Wrap(
              spacing: runSpacing,
              runSpacing: spacing,
              children: _generateGroupButtons(),
            ),
          )
        : SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Container(
              margin: margin,
              child: Row(
                children: _addRowRunSpacing(_generateGroupButtons()),
              ),
            ),
          );
  }

  List<Widget> _generateGroupButtons() {
    return values
        .map(
          (e) => SizedBox(
            height: height,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: padding ?? const EdgeInsets.fromLTRB(0, xxxs, sm, xxxs),
                backgroundColor: groupValue == e ? primary : secondary.withAlpha(25),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(40),
                ),
              ),
              onPressed: () => onTap(e),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Radio(
                    value: e,
                    visualDensity: VisualDensity.compact,
                    groupValue: groupValue,
                    onChanged: (sport) => sport != null ? onTap(e) : null,
                    fillColor: MaterialStateProperty.resolveWith(
                      (states) => states.contains(MaterialState.selected) ? onPrimary : secondary.withAlpha(200),
                    ),
                  ),
                  Text(
                    displayNames != null
                        ? (displayNames![e] ?? toBeginningOfSentenceCase(e)!)
                        : toBeginningOfSentenceCase(e)!,
                    style: textTheme.bodyMedium?.copyWith(
                      color: groupValue == e ? onPrimary : secondary.withAlpha(200),
                      letterSpacing: letterSpacing,
                      fontSize: fontSize,
                    ),
                  ),
                ],
              ),
            ),
          ),
        )
        .toList();
  }

  List<Widget> _addRowRunSpacing(List<Widget> buttonList) {
    final List<Widget> buttons = buttonList.fold(
      [],
      // Bug, SizedBox is added at the end.
      (previousValue, element) => previousValue
        ..add(element)
        ..add(
          SizedBox(width: runSpacing),
        ),
    )..removeLast();
    if (tail != null) buttons.add(tail!);
    return buttons;
  }
}
