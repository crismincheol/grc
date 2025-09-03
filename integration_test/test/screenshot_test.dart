import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patrol_finders/patrol_finders.dart';

import '../common_test.dart';
import 'chat_test.dart';
import 'open_menu_screen_test.dart';
import 'post_test.dart';
import 'profile_test.dart';

Future<void> screenShootScreen(PatrolTester $) async {
  await setUpFirebase();
  await pumpGrc($);

  if (!$(#HomeFeed).visible) {
    await loginWithScret($, "348721891");
  }
  await $.pumpAndTrySettle();
  await Future.delayed(const Duration(seconds: 2));
  await pumpAndSettleAndScreenshot($, 'home_screen');
  await Future.delayed(const Duration(seconds: 1));

  await tapMainNav($); // display nav bar
  await displayAllMenuScreen($); // display all menu screen
  await creatingYoutubePostTest($); // creating post test screenshots
  await pumpAndDelay($);
  await chatScreen($); // create chat test screenshots
  await $(#HomeFeed).tap();
  await pumpAndDelay($);
  await profileScreen($); // profile test screenshots
}

Future<void> otherUserScreenshot(PatrolTester $) async {
  await setUpFirebase();

  await pumpGrc($);

  if (!$(#HomeFeed).visible) {
    await loginWithScret($, "400500600");
  }
  await followAndCommentOnPost($);
  await addPostToFavorite($);
  await blockUser($);
  await showCommentBottomSheet($);
  await followUnfollowUser($);
}

//
Future<void> tapMainNav(PatrolTester $) async {
  // chaat screen
  await $(#HomeChat).tap();
  await Future.delayed(const Duration(seconds: 1));
  await pumpAndSettleAndScreenshot($, 'chat_screen');

  // add post screen
  await $(#HomeAdd).tap();
  await Future.delayed(const Duration(seconds: 1));
  await pumpAndSettleAndScreenshot($, 'add_post_screen');

  // seach screen
  await $(#HomeSearch).tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'user_search_screen');
  await $(#UserSearchFilterButton).tap();
  await Future.delayed(const Duration(seconds: 1));
  await $(find.byType(TextButton)).at(0).tap();
  await pumpAndDelay($);
  await $(find.byType(TextButton)).at(4).tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'user_search_with_filter');

  await $(#UserSearchFilterButton).tap();
  await pumpAndDelay($);

  // home screen
  await $(#HomeFeed).tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'home_feed_screen');
}

// screenshot function for profile screen
Future<void> profileScreen(PatrolTester $) async {
  await updateProfile($);
  await editBirthdayGender($);
  await coachType($, type: 'Coach');
  await sportType($);
  await positionProfile($);
  await schoolProfile($);
  await leagueProfile($);

  await coachType($, type: 'Player');

  await playerPositionProfile($);

  await $(find.byKey(const Key('Profile_School Level - Grade'))).tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'school_level_screen');
  await back($);
  await pumpAndDelay($);

  await gpaProfile($);

  // profile screen
}
