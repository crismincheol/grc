import 'package:firebase_core/firebase_core.dart';
import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grc/firebase_options.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/grc_app.dart';
import 'package:grc/state/app.state.dart';
import 'package:patrol_finders/patrol_finders.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'test/open_menu_screen_test.dart';
import 'the_test.dart';

Future setUpFirebase() async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
}

Future setUpSupabase() async {
  /// initialize supabase here and disable initialization in GrcApp.
  await Supabase.initialize(
    url: 'https://crhqrbyjksnyqdrpqedr.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImNyaHFyYnlqa3NueXFkcnBxZWRyIiwicm9sZSI6ImFub24iLCJpYXQiOjE2NzQxODg0NDksImV4cCI6MTk4OTc2NDQ0OX0.r1Ke5LhgAYDDgBwH_4zJJaqWr_txUPWQGh3bCoIh8is',
  );
}

Future<void> logout(PatrolTester $) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await pumpGrc($);
  await UserService.instance.signOut();
  await $.pumpAndSettle();
  await Future.delayed(const Duration(seconds: 1));
}

// login as a reviewer
Future<void> loginAsReviewer(PatrolTester $) async {
  await setUpFirebase();
  await $.pumpWidget(const GrcApp(
    test: true,
  ));
  await loginWithScret($, "400500600");
}

// login as admin
Future<void> loginAsAdmin(PatrolTester $) async {
  await setUpFirebase();
  await $.pumpWidget(const GrcApp(
    test: true,
  ));
  await loginWithScret($, "100200300");
}

// login as test user
Future<void> testAsTestUser(PatrolTester $) async {
  await setUpFirebase();

  await pumpGrc($);
  await normalUserLogin($);

  await logoutFromMenu($);
}

Future<void> openMenu(PatrolTester $) async {
  await $(find.byWidgetPredicate((widget) => widget is FaIcon && widget.icon == FontAwesomeIcons.lightBars))
      .scrollTo(scrollDirection: AxisDirection.up)
      .tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'menu_screen');
}

// login as a noraml user. this will log in the app with sms code
Future<void> normalUserLogin(PatrolTester $) async {
  await pumpAndSettleAndScreenshot($, 'entry');
  await Future.delayed(const Duration(seconds: 1));

  await openTermsAndCondition($);
  // login
  await loginSteps($, "1111111111");
}

Future<void> loginWithScret(PatrolTester $, String no) async {
  await openTermsAndCondition($);
  // await tapYesOnAgreementDialog($);
  await loginSteps($, no);
}

Future<void> openTermsAndCondition(PatrolTester $) async {
  // terms and agreemnt checbox
  await $(#EntryTermsAndConditions).tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'entry_terms_and_conditions');

  await $(#TermsAndConditionsScreen_AgreeButton).scrollTo().tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'entry_terms_and_conditions_agree');
}

Future<void> loginSteps(PatrolTester $, String no) async {
  // login

  // step 1
  await $(#EntryLoginWithPhoneNumberButton).tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'login_step_one');
  await Future.delayed(const Duration(seconds: 1));
  await openCountryCodePicker($);
  await chooseCountryUs($);

  // step 2
  await $(#EntryPhoneNumberField).enterText(no);
  await pumpAndSettleAndScreenshot($, 'entry_phone_number');
  await $(#EntrySendVerificationCodeButton).tap();
  await pumpAndDelay($);
  await Future.delayed(const Duration(seconds: 2));

  // step 3 - entering sms code

  if (no != '348721891' && no != '400500600') {
    await enterSmsVerifyCode($);
  }
}

Future<void> openCountryCodePicker(PatrolTester $) async {
  // country code picker
  await $(#EntryCountryCodePicker).tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'entry_country_code_picker');
}

Future<void> chooseCountryUs(PatrolTester $) async {
  await $(find.text('+1 United States')).tap();
  await $.pumpAndSettle();
  await pumpAndSettleAndScreenshot($, 'entry_country_code_picker_us');
}

Future<void> enterSmsVerifyCode(PatrolTester $) async {
  await $(#EntrySmsCodeField).tap();
  await pumpAndDelay($);
  await $(#EntrySmsCodeField).enterText('111111');
  await pumpAndSettleAndScreenshot($, 'entry_sms_code');
  await pumpAndDelay($);
  await Future.delayed(const Duration(seconds: 2));
  await $(#EntryVerifySmsCodeButton).tap();
  await pumpAndDelay($);
}

/// this will pump and try settle the widget and delay it in a few seconds
Future<void> pumpAndDelay(PatrolTester $) async {
  await $.pumpAndTrySettle();
  await Future.delayed(const Duration(seconds: 1));
}

Future<void> pumpDelay(PatrolTester $) async {
  await $.pump();
  await Future.delayed(const Duration(seconds: 1));
}

// this will click the back button on the screen
Future<void> back(PatrolTester $) async {
  if ($(find.byIcon(Icons.arrow_back_ios)).visible) {
    await $(find.byIcon(Icons.arrow_back_ios)).tap();
  }

  if ($(find.byIcon(Icons.arrow_back)).visible) {
    await $(find.byIcon(Icons.arrow_back)).tap();
  }

  if ($(#RegistrationBackButton).exists) {
    await $(#RegistrationBackButton).tap();
  }
  await pumpAndDelay($);
}

/// Take a screenshot of the current screen.
///
/// This is a workaround for running flutter default integration tests with screenshot.
/// This code is not working with patrol. This is why we put it optional.
///
/// Not that, this will do pumpAndTrySettle(). So, you don't need to do it again even if
/// the test runs by patrol. It will simply not taking screenshot but do pump and settle.

Future pumpAndSettleAndScreenshot(PatrolTester $, String name) async {
  if (binding != null) {
    await binding!.convertFlutterSurfaceToImage(); // 안드로이드 전용 코드
  }
  await $.pumpAndTrySettle();

  if (binding != null) {
    await binding!.takeScreenshot(name);
  }
}

Future<void> pumpGrc(PatrolTester $) async {
  await $.pumpWidget(
    ChangeNotifierProvider(
      create: (_) => AppState(),
      child: GrcApp(
        test: true,
        themeMode: mode ? ThemeMode.dark : ThemeMode.system,
      ),
    ),
  );
}
