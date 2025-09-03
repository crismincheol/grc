import 'dart:async';

import 'package:flutter/material.dart';
import 'package:grc/global.dart';
import 'package:grc/screens/entry/entry.phone_sign_in.dialog.dart';
import 'package:grc/screens/entry/terms_and_conditions.screen.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/logo_text.dart';
import 'package:auto_size_text/auto_size_text.dart';

class EntryScreen extends StatefulWidget {
  static const String routeName = '/entry';
  const EntryScreen({super.key});

  @override
  State<EntryScreen> createState() => _EntryScreenState();
}

class _EntryScreenState extends State<EntryScreen> {
  bool hasAgree = false;

  TextStyle get titleLarge => Theme.of(context).textTheme.titleLarge!;
  TextStyle get titleMedium => Theme.of(context).textTheme.titleMedium!;
  TextStyle get labelMedium => Theme.of(context).textTheme.labelMedium!;
  TextStyle get labelSmall => Theme.of(context).textTheme.labelSmall!;

  Size get mediaQuery => MediaQuery.of(context).size;

  @override
  void initState() {
    super.initState();

    // scheduleMicrotask(() async {
    //   PackageInfo packageInfo = await PackageInfo.fromPlatform();

    //   String appName = packageInfo.appName;
    //   String packageName = packageInfo.packageName;
    //   String version = packageInfo.version;
    //   String buildNumber = packageInfo.buildNumber;

    //   print(" appName: $appName, packageName: $packageName, version: $version, buildNumber: $buildNumber");
    // });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Stack(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(600),
              bottomRight: Radius.circular(140),
            ),
            child: SizedBox(
              width: double.infinity,
              height: mediaQuery.height * 0.75,
              child: Image.asset(
                'assets/images/entry_background.webp',
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(
            width: double.infinity,
            height: 150,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.white.withOpacity(0),
                  Colors.black.withOpacity(0),
                  Colors.black.withOpacity(0.4),
                  Colors.black.withOpacity(0.5),
                  Colors.black.withOpacity(0.4),
                  Colors.black.withOpacity(0),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: md, top: md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const LogoText(),
                      Text(
                        'Connect With Coaches And Players'.tr(ko: '코치와 선수들이 함께하는 공간'),
                        style: labelMedium.copyWith(color: Colors.white),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.only(left: md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Checkbox(
                            key: const Key('EntryAgreeCheckbox'),
                            value: hasAgree,
                            onChanged: (value) {
                              setState(() => hasAgree = !hasAgree);
                            },
                            side: BorderSide(
                              color: Theme.of(context).colorScheme.primary,
                              width: 2,
                            ),
                          ),
                          spaceXs,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 14),
                                GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: () => setState(() => hasAgree = !hasAgree),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      AutoSizeText(
                                        'Do you agree to the terms and conditions?'.tr(ko: '가입 약관에 동의하십니까?'),
                                        maxLines: 1,
                                        minFontSize: fsXs,
                                        maxFontSize: fsLg,
                                        style: TextStyle(
                                          color: Theme.of(context).colorScheme.surfaceTint,
                                          letterSpacing: 0.05,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      spaceXs,
                                    ],
                                  ),
                                ),
                                GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: () => displayTermsAndConditions(),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      spaceXxs,
                                      Text(
                                        key: const Key('EntryTermsAndConditions'),
                                        'View the terms and conditions'.tr(ko: '이용약관 보기'),
                                        style: Theme.of(context).textTheme.labelSmall!.copyWith(
                                              color: Theme.of(context).colorScheme.onBackground.withAlpha(150),
                                              letterSpacing: 0.4,
                                            ),
                                      ),
                                      spaceSm,
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        // need to review what is the best way to size the space
                        padding: const EdgeInsets.only(left: 47.0),
                        child: ElevatedButton(
                          key: const Key('EntryLoginWithPhoneNumberButton'),
                          onPressed: () async {
                            if (!hasAgree) await displayTermsAndConditions();
                            if (hasAgree) beginPhoneSignIn();
                          },
                          child: Text('Login with Phone Number'.tr(ko: '전화번호로 로그인하기')),
                        ),
                      ),
                      const SafeArea(child: spaceLg),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future displayTermsAndConditions() async {
    final termsAndConditionAgreement = await showGeneralDialog(
      context: context,
      pageBuilder: (context, _, __) => const TermsAndConditionsScreen(),
    );
    if (termsAndConditionAgreement == null) return;
    if (!mounted) return;
    setState(() => hasAgree = termsAndConditionAgreement == true);
  }

  beginPhoneSignIn() {
    showDialog(
      context: context,
      builder: (context) => const EntryPhoneSignInDilaog(),
    );
  }
}
