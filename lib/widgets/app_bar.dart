import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
// import 'package:grc/functions/functions.dart';
import 'package:grc/screens/menu/menu.screen.dart';

PreferredSizeWidget appBar(
    {required Widget title, Widget? leading, List<Widget>? actions}) {
  return AppBar(
    leading: leading,
    title: title,
    actions: actions,
  );
}

PreferredSizeWidget staticAppBar({
  required BuildContext context,
  Key? textKey,
  Key? iconKey,
  required String title,
  Widget? leading,
  List<Widget>? actions,
  bool? centerTitle,
  double? leadingWidth,
}) {
  return AppBar(
    leading: leading,
    leadingWidth: leadingWidth,
    title: Text(
      title,
      key: textKey,
    ),
    centerTitle: centerTitle,
    actions: [
      IconButton(
        key: iconKey,
        // onPressed: () => openMenuScreen(context),
        onPressed: () => context.push(MenuScreen.routeName),
        icon: const FaIcon(FontAwesomeIcons.bars),
      ),
    ],
  );
}
