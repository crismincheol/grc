import 'dart:async';

import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';
import 'package:grc/screens/chat/chat.screen.dart';
import 'package:grc/screens/feed/feed.list.screen.dart';
import 'package:grc/screens/menu/menu.screen.dart';
import 'package:grc/screens/search/search.screen.dart';
import 'package:grc/screens/user/profile.screen.dart';
import 'package:grc/screens/user/required_profile/required_profile.name.screen.dart';
import 'package:grc/state/app.state.dart';
import 'package:provider/provider.dart';

// import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = '/';

  const HomeScreen({
    super.key,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    firstRunProcedures();

    // WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
    //   Navigator.of(context).push(MaterialPageRoute(builder: (context) => const EmailLoginScreen()));
    // });

    Timer(const Duration(milliseconds: 500), () {
      // print(myUid);
      // showGeneralDialog(context: context, pageBuilder: ($, $$, $$$) => const AccountReadyScreen());
      // context.push(ResignScreen.routeName);

      // Navigator.of(context).push(MaterialPageRoute(
      //     builder: (context) => const AdminReportListScreen()));

      // Navigator.of(context).push(MaterialPageRoute(
      //     builder: (context) => const AdminChatRoomListScreen()));
    });
  }

  firstRunProcedures() async {
    final user = await User.get(myUid!);
    _checkUserExist(user);
    _checkFirstLogin(user);
  }

  // if user is null, definetly user is a first time user
  _checkUserExist(User? user) async {
    if (user != null) return;
    _goToRequiredProfileNameScreen();
  }

  // if this is not the first login, do nothing
  _checkFirstLogin(User? user) {
    final athlete = Athlete.fromUser(user!);
    if (!athlete.firstLogin) return;
    _goToRequiredProfileNameScreen();
  }

  _goToRequiredProfileNameScreen() {
    if (!mounted) return;
    context.go(RequiredProfileNameScreen.routeName);
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // AppService.instance.init(context: () => context);
    return Selector<AppState, int>(
      builder: (context, value, _) => Scaffold(
        body: IndexedStack(
          index: value,
          children: const [
            FeedListScreen(),
            ChatScreen(),
            // FeedEditScreen(),
            SearchScreen(),
            ProfileScreen(),
            MenuScreen(),
          ],
        ),
        bottomNavigationBar: NavigationBarTheme(
          data: const NavigationBarThemeData(
            labelTextStyle: MaterialStatePropertyAll(
              TextStyle(fontSize: sm, fontWeight: FontWeight.w200),
            ),
            labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
          ),
          child: NavigationBar(
            selectedIndex: value,
            onDestinationSelected: (index) => AppState.of.updateHomeIndx(index),
            destinations: const [
              NavigationDestination(key: Key('HomeFeed'), icon: FaIcon(FontAwesomeIcons.lightHouse), label: 'Home'),
              NavigationDestination(key: Key('HomeChat'), icon: FaIcon(FontAwesomeIcons.lightComment), label: 'Chat'),
              // NavigationDestination(key: Key('HomeAdd'), icon: FaIcon(FontAwesomeIcons.lightSquarePlus), label: 'Add'),
              NavigationDestination(
                  key: Key('HomeSearch'), icon: FaIcon(FontAwesomeIcons.lightMagnifyingGlass), label: 'Search'),
              NavigationDestination(
                  key: Key('HomeProfile'), icon: FaIcon(FontAwesomeIcons.lightCircleUser), label: 'Profile'),
              NavigationDestination(key: Key('HomeAdd'), icon: FaIcon(FontAwesomeIcons.lightBars), label: 'Add'),
            ],
          ),
        ),
      ),
      selector: (context, state) => state.homeIndex,
    );
  }
}
