import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';
import 'package:grc/models/menu.dart';
import 'package:grc/screens/about/about.screen.dart';
import 'package:grc/screens/admin/admin.screen.dart';
import 'package:grc/screens/entry/entry.screen.dart';
import 'package:grc/screens/favorite/favorite.screen.dart';
import 'package:grc/screens/home/home.screen.dart';
import 'package:grc/screens/menu/menu.grid_view.dart';
import 'package:grc/screens/user/user_activity/user_activity.screen.dart';
import 'package:grc/screens/user/my.blocked_users.screen.dart';
import 'package:grc/screens/user/my.followers.screen.dart';
import 'package:grc/screens/user/my.following.screen.dart';
import 'package:grc/screens/user/my.viewers.screen.dart';
import 'package:grc/screens/user/resign.screen.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/state/app.state.dart';
import 'package:grc/widgets/row.user.info.dart';

class MenuScreen extends StatefulWidget {
  static const String routeName = '/menu';
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  bool up = true;

  bool get _hasEnoughSpace => MediaQuery.of(context).size.height >= 750;
  double get _logoSize => _hasEnoughSpace ? 100 : 50;
  double get _spaceBetweenLogoAndMenu => _hasEnoughSpace ? xs : xxs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(md, sm, md, 0),
                  child: Column(
                    children: [
                      spaceMd,
                      const RowUserInfo(),
                      Padding(
                        padding: const EdgeInsets.only(right: sm),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            ElevatedButton(
                                style: ButtonStyle(
                                  textStyle: MaterialStateProperty.all(
                                    TextStyle(foreground: Paint()..color = Theme.of(context).colorScheme.secondary),
                                  ),
                                  visualDensity: VisualDensity.compact,
                                  backgroundColor: MaterialStateProperty.all(Theme.of(context).colorScheme.surface),
                                ),
                                onPressed: () {
                                  AppState.of.updateHomeIndx(4);
                                  context.go(HomeScreen.routeName);
                                },
                                child: Text('Edit'.tr(ko: '편집'))),
                            spaceXs,
                            ElevatedButton(
                              key: const Key('MenuPublicProfile'),
                              style: ButtonStyle(
                                textStyle: MaterialStateProperty.all(
                                  TextStyle(foreground: Paint()..color = Theme.of(context).colorScheme.secondary),
                                ),
                                visualDensity: VisualDensity.compact,
                                backgroundColor: MaterialStateProperty.all(Theme.of(context).colorScheme.surface),
                              ),
                              onPressed: () {
                                UserService.instance.showPublicProfileScreen(context: context, uid: my!.uid);
                              },
                              child: Text('View'.tr(ko: '보기')),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                _hasEnoughSpace ? const SizedBox(height: xxl + xxl) : const SizedBox(height: sm),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => context.push(AboutScreen.routeName),
                  child: Column(
                    children: [
                      Image.asset(
                        logoImagePath,
                        width: 93,
                        fit: BoxFit.contain,
                      ),
                      spaceXs,
                      Text(
                        key: const Key('AboutText'),
                        appName,
                        style: titleStyle.copyWith(
                          fontSize: sm,
                          letterSpacing: 0.1,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Positioned(
              bottom: 0,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onVerticalDragEnd: (details) {
                  /// if the user dragged down, print 'user dragged down'
                  /// if the user dragged up, print 'user dragged up'
                  ///
                  if (details.primaryVelocity! > 0) {
                    // dog(MediaQuery.of(context).size.height);
                    setState(() {
                      up = false;
                    });
                  } else if (details.primaryVelocity! < 0) {
                    setState(() {
                      up = true;
                    });
                  }
                },
                child: AnimatedContainer(
                  padding: const EdgeInsets.only(
                    left: xs,
                    right: xs,
                  ),
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  width: MediaQuery.of(context).size.width,
                  height: (up ? 300 + _logoSize + 17 + _spaceBetweenLogoAndMenu + _spaceBetweenLogoAndMenu : 221),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(32),
                      topRight: Radius.circular(32),
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.grey,
                        blurRadius: 4.0,
                        offset: Offset(0, 1),
                      )
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      spaceMd,
                      Center(
                        child: Container(
                          key: const Key('Notch'),
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.onSurface.withAlpha(100),
                              borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                      // menu
                      Padding(
                          padding: const EdgeInsets.only(
                            top: xl,
                            left: sm,
                            right: sm,
                          ),
                          child: MenuGridView(
                            label: 'label',
                            itemOption: [
                              Menu(
                                icon: const FaIcon(
                                  FontAwesomeIcons.thinSparkles,
                                ),
                                label: 'Followers'.tr(ko: '팔로워'),
                                key: const Key('MenuWhoFollowsMe'),
                                onTap: () => context.push(MyFollowersScreen.routeName),
                              ),
                              Menu(
                                icon: const FaIcon(FontAwesomeIcons.thinLeafHeart),
                                label: 'Following'.tr(ko: '팔로잉'),
                                key: const Key('MenuWhoIFollow'),
                                onTap: () => context.push(MyFollowingScreen.routeName),
                              ),
                              Menu(
                                icon: const FaIcon(FontAwesomeIcons.thinHeartCirclePlus),
                                label: 'Favorites'.tr(ko: '즐겨찾기'),
                                key: const Key('MenuMyFavorites'),
                                onTap: () => context.push(FavoriteScreen.routeName),
                              ),
                              Menu(
                                icon: const FaIcon(FontAwesomeIcons.thinArrowUp19),
                                label: 'Profile Views'.tr(ko: '프로필 조회'),
                                key: const Key('MenuMyViewers'),
                                onTap: () => context.push(MyViewersScreen.routeName),
                              ),
                              Menu(
                                icon: const FaIcon(FontAwesomeIcons.thinListTimeline),
                                label: 'My Activity'.tr(ko: '내 활동'),
                                onTap: () {
                                  context.push(UserActivityScreen.routeName);
                                },
                                key: const Key('MenuMyActivity'),
                              ),
                              Menu(
                                icon: const FaIcon(FontAwesomeIcons.thinUserSlash),
                                label: 'Block list'.tr(ko: '차단 목록'),
                                key: const Key('MenuBlockedList'),
                                onTap: () => context.push(MyBlockedUsersScreen.routeName),
                              ),
                              Menu(
                                icon: const FaIcon(FontAwesomeIcons.thinBell),
                                label: 'Notification'.tr(ko: '알림'),
                                key: const Key('MenuPushNotificationSetting'),
                                onTap: () => UserService.instance.showPushNotificationSettingScreen(
                                  context: context,
                                ),
                              ),
                              Menu(
                                icon: const FaIcon(FontAwesomeIcons.thinArrowRightFromBracket),
                                label: 'Logout'.tr(ko: '로그아웃'),
                                key: const Key('MenuLogout'),
                                onTap: () async {
                                  final re = await confirm(
                                      context: context,
                                      title: 'Logout'.tr(ko: '로그아웃'),
                                      message: 'Proceed on logout?'.tr(ko: '로그아웃하시겠습니까?'));
                                  if (re != true) return;
                                  AppState.of.updateHomeIndx(0);
                                  UserService.instance.signOut();
                                  if (context.mounted) {
                                    context.go(EntryScreen.routeName);
                                  }
                                },
                              ),
                              Menu(
                                icon: const FaIcon(FontAwesomeIcons.thinUserMinus),
                                label: 'Resign'.tr(ko: '탈퇴'),
                                key: const Key('MenuResign'),
                                onTap: () => context.push(ResignScreen.routeName),
                              ),
                              if (!isAdmin)
                                Menu(
                                  icon: const FaIcon(FontAwesomeIcons.thinBasketball),
                                  label: appName,
                                  key: const Key('MenuAbout'),
                                  onTap: () async {
                                    context.push(AboutScreen.routeName);
                                  },
                                ),
                              if (isAdmin)
                                Menu(
                                  icon: const FaIcon(FontAwesomeIcons.thinUserShield),
                                  label: 'Admin'.tr(ko: '관리자'),
                                  key: const Key('MenuAdmin'),
                                  onTap: () => context.push(AdminScreen.routeName),
                                ),
                            ],
                          )),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
      // bottomNavigationBar: NavigationBar(
      //   destinations: [
      //     IconButton(
      //         key: const Key('MenuHomeScreen'),
      //         onPressed: () {
      //           AppState.of.updateHomeIndx(0);
      //           context.go(HomeScreen.routeName);
      //         },
      //         icon: const FaIcon(FontAwesomeIcons.house)),
      //     IconButton(
      //         key: const Key('MenuChatScreen'),
      //         onPressed: () {
      //           AppState.of.updateHomeIndx(1);
      //           context.go(HomeScreen.routeName);
      //         },
      //         icon: const FaIcon(FontAwesomeIcons.comment)),
      //     IconButton(
      //         key: const Key('MenuAddScreen'),
      //         onPressed: () {
      //           AppState.of.updateHomeIndx(2);
      //           context.go(HomeScreen.routeName);
      //         },
      //         icon: const FaIcon(FontAwesomeIcons.squarePlus)),
      //     IconButton(
      //         key: const Key('MenuSearchScreen'),
      //         onPressed: () {
      //           AppState.of.updateHomeIndx(3);
      //           context.go(HomeScreen.routeName);
      //         },
      //         icon: const FaIcon(FontAwesomeIcons.magnifyingGlass)),
      //     IconButton(
      //         key: const Key('MenuProfileScreen'),
      //         onPressed: () {
      //           AppState.of.updateHomeIndx(4);
      //           context.go(HomeScreen.routeName);
      //         },
      //         icon: const FaIcon(FontAwesomeIcons.circleUser)),
      //   ],
      // ),
    );
  }
}
