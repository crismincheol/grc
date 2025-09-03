import 'dart:developer';

import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';
import 'package:grc/models/menu.dart';
import 'package:grc/screens/admin/admin.backfill.screen.dart';
import 'package:grc/screens/admin/admin.messaging_option.screen.dart';
import 'package:grc/screens/admin/admin.post_list.screen.dart';
import 'package:grc/screens/admin/admin.user_list.screen.dart';
import 'package:grc/screens/admin/admin.comment_list.screen.dart';
import 'package:grc/screens/admin/admn.statistics.screen.dart';
import 'package:grc/screens/menu/menu.grid_view.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/grc.appbar_title.dart';

class AdminScreen extends StatefulWidget {
  static const String routeName = '/Admin';
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: GrcAppBarTitle(title: 'IAC\'s Admin'.tr(ko: 'IAC 관리자')),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(md, xs, md, 0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              MenuGridView(label: 'User & Statistics'.tr(ko: '사용자 및 통계'), isAdmin: true, itemOption: [
                Menu(
                  icon: const FaIcon(FontAwesomeIcons.thinAddressBook),
                  label: 'User list'.tr(ko: '사용자 목록'),
                  onTap: () {
                    context.push(AdminUserListScreen.routeName);
                  },
                  key: const Key('AdminUserList'),
                ),
                Menu(
                  icon: const FaIcon(FontAwesomeIcons.thinChartPie),
                  label: 'Statistics'.tr(ko: '통계'),
                  onTap: () {
                    context.push(AdminStatisticsScreen.routeName);
                  },
                  key: const Key('AdminStatistics'),
                ),
              ]),
              MenuGridView(label: 'Activity'.tr(ko: '활동'), isAdmin: true, itemOption: [
                Menu(
                  icon: const FaIcon(FontAwesomeIcons.thinNewspaper),
                  label: 'Post List'.tr(ko: '게시물 목록'),
                  onTap: () {
                    context.push(AdminPostListScreen.routeName);
                  },
                  key: const Key('AdminPostList'),
                ),
                Menu(
                  icon: const FaIcon(FontAwesomeIcons.thinComments),
                  label: 'Comment List'.tr(ko: '댓글 목록'),
                  onTap: () {
                    context.push(AdminCommentListScreen.routeName);
                  },
                  key: const Key('AdminCommentList'),
                ),
                Menu(
                  icon: const FaIcon(FontAwesomeIcons.thinMessageExclamation),
                  label: 'Report List'.tr(ko: '신고 목록'),
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (c) => const AdminReportListScreen()));
                  },
                  key: const Key('AdminReportList'),
                ),
                Menu(
                  icon: const FaIcon(FontAwesomeIcons.thinGrid2),
                  label: 'Category List'.tr(ko: '카테고리 목록'),
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (c) => const AdminCategoryListScreen()));
                  },
                  key: const Key('AdminCategoryList'),
                ),
                Menu(
                  icon: const FaIcon(FontAwesomeIcons.thinMessages),
                  label: 'Chat Room List'.tr(ko: '채팅방 목록'),
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (c) => const AdminChatRoomListScreen()));
                  },
                  key: const Key('AdminChatRoomList'),
                ),
                Menu(
                  icon: const FaIcon(FontAwesomeIcons.thinList),
                  label: 'Activity logs'.tr(ko: '활동 로그'),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (c) => const ActivityLogListViewScreen(),
                      ),
                    );
                  },
                  key: const Key('AdminActivityLogs'),
                ),
                Menu(
                  icon: const FaIcon(FontAwesomeIcons.thinFile),
                  label: 'File List'.tr(ko: '파일 목록'),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (c) => AdminFileListScreen(
                          onTap: (file) async {
                            log(file.toString());
                            if (file.type == StorageType.user.name) {
                              UserService.instance.showPublicProfileScreen(
                                context: context,
                                uid: file.uid,
                              );
                            } else if (file.type == StorageType.post.name) {
                              final post = await Post.getByUrl(file.url);
                              if (!mounted) return;
                              PostService.instance.showPostViewScreen(
                                context: FireFlutterService.instance.context,
                                post: post,
                              );
                            }
                          },
                        ),
                      ),
                    );
                  },
                  key: const Key('AdminFileList'),
                ),
              ]),
              MenuGridView(label: 'Settings'.tr(ko: '환경'), isAdmin: true, mainAxisExtent: 80, itemOption: [
                Menu(
                  icon: const FaIcon(FontAwesomeIcons.thinBell),
                  label: 'Push Notification'.tr(ko: '푸시 알림'),
                  key: const Key('AdminPushNotification'),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (c) => const AdminMessagingScreen(),
                    ),
                  ),
                ),
                Menu(
                  icon: const FaIcon(FontAwesomeIcons.thinBellPlus),
                  label: 'Push \n Notification Options'.tr(ko: '푸시 알림 옵션'),
                  onTap: () {
                    context.push(AdminMessagingOptionScreen.routeName);
                  },
                  key: const Key('AdminPushNotificationOptions'),
                ),
                Menu(
                  icon: const FaIcon(FontAwesomeIcons.thinRecycle),
                  label: 'Backfill \n Firestore into Supabase'.tr(ko: 'Supabase로 Firestore 백필'),
                  onTap: () {
                    context.push(AdminBackfillScreen.routeName);
                  },
                  key: const Key('MenuAdminBackfill'),
                ),
                Menu(
                  icon: const FaIcon(FontAwesomeIcons.thinPalette),
                  label: 'Color Scheme'.tr(ko: '색상 스키마'),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (c) => const ColorSchemeScreen(),
                      ),
                    );
                  },
                  key: const Key('AdminColorScheme'),
                ),
              ]),
              spaceMd
            ],
          ),
        ),
      ),
    );
  }

  tile(Widget icon, String text, Function() onTap, {Key? key}) {
    return ListTile(
      // visualDensity: VisualDensity.compact,
      leading: SizedBox(
        width: 48,
        height: 48,
        child: Center(
          child: Theme(
            data: Theme.of(context).copyWith(iconTheme: const IconThemeData(size: 28)),
            child: icon,
          ),
        ),
      ),
      title: Text(
        text,
        style: TextStyle(
          fontWeight: FontWeight.w300,
          color: Theme.of(context).colorScheme.secondary,
          fontSize: fsMd,
        ),
      ),
      onTap: () => onTap(),
      key: key,
    );
  }
}
