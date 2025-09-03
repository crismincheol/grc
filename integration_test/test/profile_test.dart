import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grc/grc_app.dart';
import 'package:patrol_finders/patrol_finders.dart';

import '../common_test.dart';
import 'screenshot_test.dart';

Future<void> profileTest(PatrolTester $) async {
  await setUpFirebase();
  await $.pumpWidget(const GrcApp(
    test: true,
  ));

  if (!$(#HomeFeed).visible) {
    await loginWithScret($, "100200300");
  }

  await profileScreen($);
}

Future<void> updateProfile(PatrolTester $) async {
  await pumpAndDelay($);
  await $(#HomeProfile).tap();

  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'profile_screen');

  await $(#EditProfileButton).tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'edit_profile_screen');

  await $(#Profile_Name).scrollTo().tap();
  await $.pumpAndSettle();
  await Future.delayed(const Duration(seconds: 1));
  await pumpAndSettleAndScreenshot($, 'profile_name_screen');

  await back($);
}

Future<void> editBirthdayGender(PatrolTester $) async {
  //
  await $(find.byKey(const Key('Profile_Age/Gender'))).scrollTo().tap();
  await $.pumpAndSettle();
  await Future.delayed(const Duration(seconds: 1));
  await pumpAndSettleAndScreenshot($, 'edit_birthday_gender_screen');
  await back($);
}

Future<void> coachType(PatrolTester $, {String? type}) async {
  await $(find.byKey(const Key('Profile_User Type'))).scrollTo().tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'profile_type_screen_coach');

  if (type == 'Coach') {
    await $(#CoachChip).tap();
    await pumpAndDelay($);
  }
  if (type == 'Player') {
    await $(#PlayerChip).tap();
    await pumpAndDelay($);
  }

  if (type == null) {
    await back($);
  }
}

Future<void> sportType(PatrolTester $) async {
  await $(#Profile_Sport).scrollTo().tap();
  await pumpAndDelay($);
  await Future.delayed(const Duration(seconds: 2));
  await pumpAndSettleAndScreenshot($, 'profile_sports_screen');
  await back($);
}

Future<void> positionProfile(PatrolTester $) async {
  if ($(#Profile_Position).exists) {
    await $(#Profile_Position).scrollTo().tap();
  }
  if ($(find.byKey(const Key('Profile_Coach Position'))).exists) {
    await $(find.byKey(const Key('Profile_Coach Position'))).scrollTo().tap();
  }
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'profile_position_screen');
  await back($);
}

Future<void> schoolProfile(PatrolTester $) async {
  await $(#Profile_School).scrollTo().tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'profile_school_screen');
  await back($);
  await pumpAndDelay($);
}

Future<void> gpaProfile(PatrolTester $) async {
  await $(#Profile_GPA).scrollTo().tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'profile_gpa_screen');
  await back($);
}

Future<void> leagueProfile(PatrolTester $) async {
  await $(#Profile_League).scrollTo().tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'profile_league_screen');
  await back($);
}

Future<void> playerPositionProfile(PatrolTester $) async {
  await $(#Profile_Position).scrollTo().tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'player_position_screen');
  await back($);
}
