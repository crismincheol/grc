import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/global.dart';

class GrcDialog extends StatelessWidget {
  const GrcDialog({
    super.key,
    this.title,
    this.message,
    this.actions,
    this.content,
    this.width,
    this.backgroundColor,
    this.padding,
  });

  final String? title;
  final String? message;
  final List<Widget>? actions;
  final Widget? content;
  final double? width;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    // Added Alert Dialog here because we need it to
    // move when the keyboard is shown
    return AlertDialog(
      backgroundColor: Colors.transparent,
      contentPadding: EdgeInsets.zero,
      elevation: 0,
      shadowColor: Colors.transparent,
      content: SingleChildScrollView(
        // Need to review for overflow solution
        clipBehavior: Clip.none,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    margin: const EdgeInsets.only(top: 28),
                    width: width ?? MediaQuery.of(context).size.width * 0.7,
                    child: ClipPath(
                      clipper: MyClipper(),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Material(
                          child: Container(
                            padding: padding ?? const EdgeInsets.only(top: 0, left: 24, right: 24, bottom: 8),
                            color: backgroundColor ?? Theme.of(context).colorScheme.primaryContainer,
                            child: Column(
                              children: [
                                if (content != null) ...[
                                  spaceXl,
                                  content!
                                ] else ...[
                                  if (title != null) ...[
                                    spaceXl,
                                    Text(
                                      title!,
                                      style: titleLarge,
                                    ),
                                  ],
                                  if (message != null) ...[
                                    spaceSm,
                                    Text(
                                      message!,
                                      style: labelMedium,
                                    ),
                                  ],
                                ],
                                spaceXs,
                                if (actions != null)
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    mainAxisSize: MainAxisSize.min,
                                    children: actions!,
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.topCenter,
                  child: ClipOval(
                    child: Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: primary.tone(40), width: 3),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(6.0),
                        child: Image.asset(
                          logoImagePath,
                          fit: BoxFit.cover,
                        ),
                        // check if ClipOval here is actually needed
                        // child: ClipOval(
                        //     child: Image.asset(
                        //   logoImagePath,
                        //   fit: BoxFit.cover,
                        // )),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class MyClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0.0, size.height);
    path.lineTo(size.width, size.height);
    path.lineTo(size.width, 0.0);
    path.addOval(Rect.fromCircle(center: Offset(size.width / 2, 0.0), radius: 31.0));
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
