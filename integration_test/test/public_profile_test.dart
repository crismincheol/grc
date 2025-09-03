import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patrol_finders/patrol_finders.dart';

import '../common_test.dart';

Future<void> publicProfileTest(PatrolTester $) async {
  await pumpAndDelay($);
  await $(#FeedMenuButton).tap();
  await pumpAndSettleAndScreenshot($, 'my_public_profile');
  await Future.delayed(const Duration(seconds: 1));
  await openPublicProfile($);
  await myPublicProfile($);
  await pumpAndDelay($);
  await otherPublicProfile($);
  await followPublicProfile($);
}

Future<void> myPublicProfile(PatrolTester $) async {
  await $(#PublicProfileCameraButton).tap();
  await pumpAndSettleAndScreenshot(
      $, 'public_profile_upload_image_bottom_sheet');
  await Future.delayed(const Duration(seconds: 1));

  await $('Close').tap();
  await pumpAndDelay($);

  await back($);
}

Future<void> otherPublicProfile(PatrolTester $) async {
  // open display user menu

  await $(#MenuDisplayUsers).scrollTo().tap();

  await pumpAndSettleAndScreenshot($, 'display_users_screen');
  await Future.delayed(const Duration(seconds: 2));

  await $('Yaw Nick Lodion').scrollTo().tap();
  await pumpAndSettleAndScreenshot($, 'ather_user_public_screen');
  await Future.delayed(const Duration(seconds: 1));

  // like unlike

  await likeUnlike($);
  await userFavoritePublicProfile($);
}

Future<void> likeUnlike(PatrolTester $) async {
  // like
  await $(#PublicProfileLikeButton).tap();
  await pumpAndDelay($);
  await $(#PublicProfileLikeButton).tap();
  await pumpAndDelay($);
}

// favorite user and checkout if it is in favorite list
Future<void> userFavoritePublicProfile(PatrolTester $) async {
  // tap on favorite
  await $('Favorite').tap();
  await pumpAndDelay($);

  await $('Dismiss').tap();
  await pumpAndDelay($);

  // back to menu
  await back($);
  await back($);

  // go to my favorite screen
  await $(#MenuMyFavorites).tap();
  await pumpAndDelay($);

  // checking if there  is the user in the favorite screen
  await $('Yaw Nick Lodion')
      .scrollTo(scrollDirection: AxisDirection.right)
      .tap();
  await pumpAndDelay($);

  // unfavorite the user
  await $('Unfavorite').tap();
  await pumpAndDelay($);
  await $('Dismiss').tap();
  await pumpAndDelay($);

  // go back
  await back($);
  await back($);

  // go back again to my favorites screen to check if the user is gone
  await $(#MenuMyFavorites).tap();
  await pumpAndDelay($);

  await $(find.byType(Card))
      .last
      .scrollTo(scrollDirection: AxisDirection.right);

  await back($);
}

// follow user and check following screen
Future<void> followPublicProfile(PatrolTester $) async {
  // go to menu display
  await $(#MenuDisplayUsers).scrollTo().tap();
  await pumpAndDelay($);

  // find user
  await $('Yaw Nick Lodion').scrollTo().tap();
  await pumpAndDelay($);

  // fallow
  await $('Follow').tap();
  await pumpAndDelay($);

  await back($);
  await back($);

  // check if the user is on the list on the who i follow
  await $(#MenuWhoIFollow).tap();
  await pumpAndDelay($);

  // check if it is on the list
  await $('Yaw Nick Lodion').scrollTo().tap();
  await pumpAndDelay($);

  await $('Unfollow').tap();
  await pumpAndDelay($);

  await back($);
  await back($);

  // check if its remove from the list
  await $(#MenuWhoIFollow).tap();
  await pumpAndDelay($);

  await $(find.byType(ListTile)).last.scrollTo();
  await pumpAndDelay($);

  await back($);
}

// open public profile
Future<void> openPublicProfile(PatrolTester $) async {
  await $(#MenuPublicProfile).tap();
  await pumpAndDelay($);
}
