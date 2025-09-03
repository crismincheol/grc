import 'package:flutter/material.dart';

class GrcTextInput extends StatelessWidget {
  const GrcTextInput({
    super.key,
    required this.controller,
    this.hintText,
    this.label,
    this.enabled = true,
    this.disabledText,
    this.keyboardType,
    this.focusNode,
    this.onChanged,
  });

  final TextEditingController controller;
  final String? hintText;
  final String? label;
  final bool enabled;
  final String? disabledText;
  final TextInputType? keyboardType;
  final FocusNode? focusNode;
  final Function(String value)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null)
          Padding(
            padding: EdgeInsets.only(
              left: (Theme.of(context)
                          .inputDecorationTheme
                          .contentPadding
                          ?.horizontal ??
                      0) /
                  2,
              bottom: 8,
            ),
            child: Text(
              label!,
              style: Theme.of(context).textTheme.labelMedium,
            ),
          ),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: enabled ? hintText : (disabledText ?? hintText),
          ),
          onChanged: onChanged,
          enabled: enabled,
          focusNode: focusNode,
        ),
      ],
    );
  }
}
