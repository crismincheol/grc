import 'package:firebase_auth/firebase_auth.dart' as fa;
import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/enums/user_type.enum.dart';
import 'package:grc/global.dart';
import 'package:grc/screens/home/home.screen.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/screens/menu/menu.screen.dart';

/// Subscribe to the user type topic.
///
/// It should be used every time when the user signs in and every time the user type changes.
Future<void> subscribeUserTypeTopic({String type = ''}) async {
  if (MessagingService.instance.initialized == false) return;

  if (notLoggedIn) return;
  // dog(currentUser.uid);

  User? u = await UserService.instance.get(currentUser.uid);

  // dog(u.toString());
  if (type.isEmpty && u!.type.isEmpty) return;

  /// unsubscribe to all other user types.
  for (final usertype in UserType.values) {
    if (usertype != type) {
      MessagingService.instance.unsubscribeToCustomTopic(usertype);
    } else {
      /// subscribe to the current user type.
      /// by default, the user type is 'player'.
      MessagingService.instance
          .subscribeToCustomTopic(type.isNotEmpty ? type : u!.type);
    }
  }
}

Future<void> signInWithEmailAndPassword(
    BuildContext context, String email, String password) async {
  try {
    await fa.FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email, password: password);
    subscribeUserTypeTopic();
    if (!context.mounted) return;
    context.go(HomeScreen.routeName);
  } catch (e) {
    toast(title: 'Login Error', message: e.toString());
  }
}

openMenuScreen(BuildContext context) {
  showGeneralDialog(
    context: context,
    pageBuilder: (context, _, __) => const SizedBox.shrink(),
    transitionBuilder: (context, a1, a2, widget) {
      var curve = Curves.linearToEaseOut.transform(a1.value);
      return Transform.scale(
        scale: curve,
        child: const MenuScreen(),
      );
    },
    transitionDuration: const Duration(milliseconds: 300),
    barrierDismissible: false,
  );
}

Widget tile(BuildContext context, Widget icon, String text, Function() onTap,
    [Key? key]) {
  return InkWell(
    key: key,
    borderRadius: BorderRadius.circular(xs),
    onTap: onTap,
    child: SizedBox(
      width: lg,
      height: md,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Theme(
            data: Theme.of(context).copyWith(
              iconTheme: IconThemeData(
                  size: md + 4, color: Theme.of(context).colorScheme.primary),
            ),
            child: icon,
          ),
          spaceXs,
          Text(
            text,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelSmall!.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: fsXs,
                  color: Theme.of(context).colorScheme.secondary,
                ),
            softWrap: true,
            maxLines: 3,
          ),
        ],
      ),
    ),
  );
}
