import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grc/grc_app.dart';
import 'package:patrol_finders/patrol_finders.dart';

import '../common_test.dart';

Future<void> menuTest(PatrolTester $) async {
  await setUpFirebase();
  await $.pumpWidget(const GrcApp(
    test: true,
  ));

  await userMenuScreen($);
  await UserService.instance.signOut();
  await adminMenuScreen($);
}

Future<void> userMenuScreen(PatrolTester $) async {
  await setUpFirebase();
  await $.pumpWidget(const GrcApp(
    test: true,
  ));
  await loginWithScret($, '400500600');
  await pumpAndDelay($);
  await openMenu(
    $,
  );

  await pumpAndSettleAndScreenshot($, 'user_menu_screen');
}

Future<void> adminMenuScreen(PatrolTester $) async {
  await setUpFirebase();
  await $.pumpWidget(const GrcApp(
    test: true,
  ));
  await loginWithScret($, '100200300');
  await pumpAndDelay($);

  await openMenu($);

  await pumpAndSettleAndScreenshot($, 'admin_with_menu_screen');

  await $(#MenuAdmin).tap();
  await pumpAndSettleAndScreenshot($, 'admin_menu_screen');
}

Future<void> displayAllMenuScreen(PatrolTester $) async {
  // open menu
  await $(#FeedMenuButton).tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'menu_screen');

  // display menu logo
  await $.dragUntilVisible(finder: $(#AboutText), view: $(#Notch), moveStep: const Offset(0, 200));
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'menu_logo_screen');

  // open public profile
  await $(#MenuPublicProfile).tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'public_profile_screen_1');
  await Future.delayed(const Duration(seconds: 1));

  if ($(#LoadMorePhotos).exists) {
    await $(#LoadMorePhotos).scrollTo();
    await pumpAndSettleAndScreenshot($, 'public_profile_screen_2');
  }
  await $(#PublicProfileBackButton).scrollTo(scrollDirection: AxisDirection.up).tap();

  // open who follow me
  await $(#MenuWhoFollowsMe).tap();
  await pumpDelay($);
  await pumpAndSettleAndScreenshot($, 'who_follows_me_screen');
  await Future.delayed(const Duration(seconds: 2));
  await back($);

  // open who i follow
  await $(#MenuWhoIFollow).tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'who_i_follow_screen');
  await Future.delayed(const Duration(seconds: 2));
  await back($);

  // open my favorite
  await $(#MenuMyFavorites).tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'my_favorites_screen');
  await Future.delayed(const Duration(seconds: 2));

  await back($);

  // open my viewers
  await $(#MenuMyViewers).tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'my_viewers_screen');
  await Future.delayed(const Duration(seconds: 2));
  await back($);

  // open blocked users
  await $(#MenuBlockedList).tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'blocked_users_screen');
  await Future.delayed(const Duration(seconds: 2));
  await back($);

  // open settings
  await $(#MenuPushNotificationSetting).tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'push_notification_setting_screen');
  await back($);

  // open resign
  await $(#MenuResign).tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'resign_screen');

  await $('Resign').tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'resign_confirm_screen');

  await $('No').tap();
  await back($);

  // open menu
  await $(#MenuAbout).tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'about_screen');
  await back($);

  // open my activity logs
  await $(#MenuMyActivity).tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'my_activity_logs_screen');
  await back($);

  if ($('Admin').exists) {
    // open admin menu
    await $(#MenuAdmin).scrollTo().tap();
    await pumpAndDelay($);
    await pumpAndSettleAndScreenshot($, 'admin_menu_screen');

    // open admin user list
    await $(#AdminUserList).tap();
    await pumpAndDelay($);
    await pumpAndSettleAndScreenshot($, 'admin_user_list_screen');
    await Future.delayed(const Duration(seconds: 2));
    await back($);

    // open admin statistics screen
    await $(#AdminStatistics).tap();
    await pumpAndDelay($);
    await pumpAndSettleAndScreenshot($, 'admin_statistics_screen');
    await Future.delayed(const Duration(seconds: 2));
    await back($);

    // open admin post list
    await $(#AdminPostList).tap();
    await pumpAndDelay($);
    await pumpAndSettleAndScreenshot($, 'admin_post_list_screen');
    await Future.delayed(const Duration(seconds: 2));
    await back($);

    // open admin comment list
    await $(#AdminCommentList).tap();
    await pumpAndDelay($);
    await pumpAndSettleAndScreenshot($, 'admin_comment_list_screen');
    await back($);

    // open admin report list
    await $(#AdminReportList).tap();
    await pumpAndDelay($);
    await pumpAndSettleAndScreenshot($, 'admin_report_list_screen');
    await Future.delayed(const Duration(seconds: 2));
    await back($);

    // open admin category list
    await $(#AdminCategoryList).tap();
    await pumpAndDelay($);
    await pumpAndSettleAndScreenshot($, 'admin_category_list_screen');
    await back($);

    // open admin chat room list
    await $(#AdminChatRoomList).tap();
    await pumpAndDelay($);
    await pumpAndSettleAndScreenshot($, 'admin_chat_room_list_screen');
    await back($);

    // open admin activity logs
    await $(#AdminActivityLogs).tap();
    await pumpAndDelay($);
    await pumpAndSettleAndScreenshot($, 'admin_activity_logs_screen');
    await back($);

    // // color scheme
    // await $(#AdminColorScheme).tap();
    // await pumpAndDelay($);
    // await pumpAndSettleAndScreenshot($, 'admin_color_scheme_screen');
    // await back($);

    // open admin push notification
    await $(#AdminPushNotification).scrollTo().tap();
    await pumpAndDelay($);
    await pumpAndSettleAndScreenshot($, 'admin_push_notification_screen');
    await back($);

    // open admin push notification option
    await $(#AdminPushNotificationOptions).scrollTo().tap();
    await pumpAndDelay($);
    await pumpAndSettleAndScreenshot($, 'admin_push_notification_option_screen');
    await back($);

    // open admin file list
    await $(#AdminFileList).scrollTo().tap();
    await pumpAndDelay($);
    await pumpAndSettleAndScreenshot($, 'admin_file_list_screen');
    await pumpAndDelay($);

    // opoen admin file list search user screen
    await $(#AdminFileListSearchUserButton).tap();
    await pumpAndDelay($);
    await pumpAndSettleAndScreenshot($, 'admin_file_list_search_user_screen');
    await pumpAndDelay($);
    await back($);
    await back($);

    // open admin backfill screen
    await $(#MenuAdminBackfill).scrollTo().tap();
    await pumpAndDelay($);
    await pumpAndSettleAndScreenshot($, 'admin_backfill_screen');
    await back($);

    await back($);
    await pumpAndDelay($);
  }

  await back($);
  await pumpAndDelay($);
}

// logout from menu test function
Future<void> logoutFromMenu(PatrolTester $) async {
  await $(#FeedMenuButton).tap();
  await pumpAndDelay($);
  await $(#MenuLogout).scrollTo().tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'logout_dialog');
  await $(#ConfirmYesButton).tap();
}
