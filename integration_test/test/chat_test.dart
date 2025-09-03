import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grc/grc_app.dart';
import 'package:patrol_finders/patrol_finders.dart';

import '../common_test.dart';

Future<void> chatWithAUserTest(PatrolTester $) async {
  await setUpFirebase();
  await $.pumpWidget(const GrcApp(
    test: true,
  ));
  await normalUserLogin($);
  await sendMessage($);
  await checkMessage($);
}

Future<void> chatScreen(PatrolTester $) async {
  await sendMessage($);
  await checkMessage($);
}

Future<void> sendMessage(PatrolTester $) async {
  await $(#HomeSearch).tap();
  await pumpAndDelay($);
  await Future.delayed(const Duration(seconds: 1));

  await $(#UserSearchTextField).tap();
  await pumpAndDelay($);
  await $(#UserSearchTextField).enterText('Yaw Nick Lodion');

  await Future.delayed(const Duration(seconds: 2));
  await pumpAndDelay($);

  await $(#UserSearchMessageButton).tap();
  await pumpAndDelay($);

  await pumpAndSettleAndScreenshot($, 'chat_room');
  await Future.delayed(const Duration(seconds: 1));

  await $(TextField).enterText('test message');
  await pumpAndDelay($);

  await $(#ChatSendButton).tap();
  await pumpAndDelay($);
}

Future<void> checkMessage(PatrolTester $) async {
  await back($);
  await pumpAndDelay($);

  await $(#HomeChat).tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'chat_list');

  await $('Yaw Nick Lodion').tap();
  await pumpAndSettleAndScreenshot($, 'chat_room_screen');
  await pumpAndDelay($);

  await $(#ChatSettings).tap();
  await pumpAndSettleAndScreenshot($, 'chat_room_settings');
  await pumpAndDelay($);

  await $(find.byIcon(Icons.close)).tap();
  await pumpAndDelay($);

  await back($);
}
