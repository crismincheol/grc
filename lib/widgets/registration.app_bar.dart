import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';

class RegistrationAppBar extends StatelessWidget implements PreferredSizeWidget {
  const RegistrationAppBar({
    super.key,
    this.title,
  }) : preferredSize = const Size.fromHeight(registrationAppBarHeight);

  // No need to make preferredSize
  // customizable since it is only used in registration
  // screens.
  @override
  final Size preferredSize;

  final String? title;

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: preferredSize,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
            ),
            // height: 205 + _bottomSpaceHeight,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Used SizedBox instead of spaceSm because
                // the spaceSm might be updated. The height of
                // the AppBar is fixed.
                const SafeArea(
                  bottom: false,
                  child: SizedBox(height: 16),
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (Navigator.of(context).canPop())
                      IconButton(
                        key: const Key('RegistrationBackButton'),
                        icon: const FaIcon(FontAwesomeIcons.chevronLeft),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    const Spacer(),
                    ClipOval(
                      child: Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: primary,
                          shape: BoxShape.circle,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(9.0),
                          child: Image.asset(
                            logoImagePath,
                            fit: BoxFit.cover,
                            color: background,
                          ),
                        ),
                      ),
                    ),
                    const Spacer(),
                    if (Navigator.of(context).canPop())
                      // This IconButton is to simply position
                      // the GRC logo. It is not clickable.
                      // Please change if we have a better way
                      // that will still be sured that the sizing is correct.
                      const IconButton(
                        icon: FaIcon(
                          FontAwesomeIcons.chevronRight,
                          color: Colors.transparent,
                        ),
                        onPressed: null,
                        color: Colors.transparent,
                      ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  title ?? '',
                  // This style was copied from grc_app.dart
                  // since we are creating a custom AppBar,
                  // added this also.
                  // Please change if we need to DRY this.
                  style: GoogleFonts.lato(
                    color: colorScheme.primary,
                    fontSize: fsXl,
                    fontWeight: FontWeight.w300,
                    letterSpacing: 0.15,
                  ),
                ),

                const SizedBox(height: 14),
              ],
            ),
          ),
          // This one shapes the arc at the bottom of the AppBar
          ClipPath(
            clipper: RoundedClipper(),
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                shape: BoxShape.rectangle,
              ),
              height: 70,
              width: double.maxFinite,
            ),
          )
        ],
      ),
    );
  }
}

// This is for the arc at the bottom of the AppBar
// No need to separate if only used here.
class RoundedClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    // start from left top
    path.lineTo(0.0, 0.0);
    // control point is the height of the Bezier curve
    // (x2, y2) is the end of the curve or line
    path.quadraticBezierTo(size.width / 2, size.height, size.width, 0.0);
    path.lineTo(size.width, 0.0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
