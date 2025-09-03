import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
// import 'package:grc/functions/functions.dart';
import 'package:grc/screens/menu/menu.screen.dart';

///
@Deprecated('Use AppBar instead')
class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  const AppHeader({
    super.key,
    required this.title,
    this.centerTitle = true,
    this.textKey,
    this.iconKey,
    this.leading,
    this.actions,
  });

  final String title;
  final bool centerTitle;
  final Key? textKey;
  final Key? iconKey;
  final Widget? leading;
  final List<Widget>? actions;

  @override
  get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: leading,
      title: Text(
        title,
        key: textKey,
      ),
      centerTitle: centerTitle,
      actions: actions ??
          [
            IconButton(
              key: iconKey,
              // onPressed: () => openMenuScreen(context),
              onPressed: () => context.push(MenuScreen.routeName),
              icon: const FaIcon(FontAwesomeIcons.bars),
            ),
          ],
    );
  }
}
