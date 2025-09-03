import 'package:flutter/material.dart';

class NoResultDisplay extends StatelessWidget {
  const NoResultDisplay({
    super.key,
    this.title,
    this.message,
    this.content,
    this.padding = const EdgeInsets.all(50.0),
    this.runSpacing = 16,
    this.spaceBetween = 160,
  });

  final String? title;
  final String? message;
  final Widget? content;
  final EdgeInsetsGeometry padding;

  /// This is the space between the title, message and content
  final double runSpacing;

  /// This is the space betweenn [the image] and [the title, message, and content]
  final double spaceBetween;

  @override
  Widget build(BuildContext context) {
    // Please review on checking the brightness (or theme mode)
    // since this is a stateless widget the context can be accessed here
    Brightness brightness = Theme.of(context).brightness;
    bool isDarkMode = brightness == Brightness.dark;
    return Center(
      child: Padding(
        padding: padding,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/no_result.png',
              fit: BoxFit.fitWidth,
              width: double.maxFinite,
              color: isDarkMode ? Colors.white.withOpacity(0.25) : null,
              colorBlendMode: isDarkMode ? BlendMode.modulate : null,
            ),
            if ([title, message, content].contains(null)) ...[
              SizedBox(height: spaceBetween),
            ],
            if (title != null) ...[
              Text(
                title!,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ],
            if (message != null) ...[
              SizedBox(height: runSpacing),
              Text(
                message!,
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ],
            if (content != null) ...[
              SizedBox(height: runSpacing),
              content!,
            ],
          ],
        ),
      ),
    );
  }
}
