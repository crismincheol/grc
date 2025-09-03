import 'package:flutter/material.dart';

import 'package:country_code_picker/country_code_picker.dart';
import 'package:firebase_auth/firebase_auth.dart' hide User;
import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/functions/functions.dart';
import 'package:grc/global.dart';
import 'package:grc/screens/home/home.screen.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/grc_dialog.dart';

class EntryPhoneSignInDilaog extends StatefulWidget {
  static const String routeName = '/PhoneSignIn';
  const EntryPhoneSignInDilaog({super.key});

  @override
  State<EntryPhoneSignInDilaog> createState() => _EntryPhoneSignInDilaogState();
}

class _EntryPhoneSignInDilaogState extends State<EntryPhoneSignInDilaog> {
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _smsCodeController = TextEditingController();
  bool waitingForSmsCode = false;

  bool get hasCountryCode => countryCode != null;
  CountryCode? countryCode;
  bool hasEnteredPhoneNumber = false;
  bool hasVerificationCode = false;

  String? verificationId;
  int? resendToken;

  TextStyle get _stepLabelStyle => Theme.of(context).textTheme.labelMedium!.copyWith(
        color: Theme.of(context).colorScheme.onBackground.tone(60),
        fontWeight: FontWeight.w400,
      );

  @override
  dispose() {
    _phoneNumberController.dispose();
    _smsCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GrcDialog(
      backgroundColor: colorScheme.surface,
      content: Padding(
        padding: const EdgeInsets.symmetric(vertical: sm, horizontal: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CountryCodePicker(
              key: const Key('EntryCountryCodePicker'),
              padding: const EdgeInsets.all(0),
              boxDecoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(8.0),
                boxShadow: const [],
              ),
              builder: (code) {
                return Center(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Sized box is added so that it's as wide as it can be
                      // Please change if you have better way
                      const SizedBox(width: double.maxFinite),
                      Text(
                        '1. Choose Country'.tr(ko: '국가 선택'),
                        style: _stepLabelStyle,
                      ),
                      countryCode == null
                          ? Container(
                              margin: const EdgeInsets.only(top: lg),
                              padding: const EdgeInsets.all(xs),
                              decoration: BoxDecoration(
                                color: Theme.of(context).colorScheme.primary,
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: sm, vertical: 2),
                                child: Center(
                                  child: Text(
                                    "Select your Country".tr(ko: '국가를 선택하세요'),
                                    style: Theme.of(context).textTheme.labelLarge!.copyWith(
                                          color: Theme.of(context).colorScheme.onPrimary,
                                        ),
                                  ),
                                ),
                              ),
                            )
                          : LeftPadding(
                              child: Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(xs),
                                    child: Image.asset(
                                      countryCode!.flagUri!,
                                      package: 'country_code_picker',
                                      width: xl,
                                    ),
                                  ),
                                  spaceSm,
                                  Expanded(
                                    child: SizedBox(
                                      height: 54,
                                      child: Align(
                                        alignment: Alignment.centerLeft,
                                        child: Text(
                                          '${countryCode!.name!}${countryCode!.dialCode!}',
                                          // minFontSize: fsMd,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                    ],
                  ),
                );
              },
              onChanged: (code) => setState(() {
                hasEnteredPhoneNumber = countryCode == code;
                countryCode = code;
              }),

              // Initial selection and favorite can be one of code ('IT') OR dial_code('+39')
              initialSelection: null,
              favorite: const ['+82', 'United States'],
              // optional. Shows only country name and flag
              showCountryOnly: false,
              // optional. Shows only country name and flag when popup is closed.
              showOnlyCountryWhenClosed: false,
              // optional. aligns the flag and the Text left
              alignLeft: false,
              barrierColor: Colors.black.withAlpha(50),
            ),
            if (hasCountryCode)
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  spaceXs,
                  Text('2. Enter Phone Number'.tr(ko: '전화번호 입력'), style: _stepLabelStyle),
                  spaceLg,
                  // Sign in with Phone Number
                  const SizedBox(width: double.maxFinite),
                  LeftPadding(
                    child: TextField(
                      key: const Key('EntryPhoneNumberField'),
                      controller: _phoneNumberController,
                      enabled: !hasEnteredPhoneNumber,
                      keyboardType: TextInputType.phone,
                      autofocus: true,
                      inputFormatters: <TextInputFormatter>[
                        FilteringTextInputFormatter.digitsOnly
                      ], // Only numbers can be entered
                      decoration: InputDecoration(
                        labelText: 'Phone Number'.tr(ko: '전화번호'),
                        labelStyle: Theme.of(context).textTheme.labelMedium,
                        prefixIcon: countryCode?.dialCode != null
                            ? Padding(
                                padding: const EdgeInsets.fromLTRB(16, 13, 4, 14),
                                child: Text(
                                  countryCode?.dialCode ?? '',
                                  maxLines: 1,
                                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                                        color: Theme.of(context).colorScheme.onBackground.tone(60),
                                      ),
                                ),
                              )
                            : null,
                      ),
                      onChanged: (value) => setState(() {}),
                    ),
                  ),
                  if (_phoneNumberController.text.length >= 8) ...[
                    if (!hasEnteredPhoneNumber) ...[
                      spaceXs,
                      LeftPadding(
                        child: ElevatedButton(
                          key: const Key('EntrySendVerificationCodeButton'),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              'Send Code'.tr(ko: '인증코드 전송'),
                              maxLines: 1,
                            ),
                          ),
                          onPressed: () async {
                            final inputNumber = _phoneNumberController.text.trim();
                            final phoneNumber = countryCode!.dialCode! + inputNumber;
                            if (phoneNumber.isEmpty) {
                              toast(title: 'Phone Number is empty', message: 'Please enter your phone number');
                              return;
                            }
                            if (inputNumber == '348721891') {
                              // login as admin
                              await signInWithEmailAndPassword(context, 'admin@grc.com', '12345a');
                              return;
                            }
                            if (inputNumber == '400500600') {
                              // login as reviewer
                              await signInWithEmailAndPassword(context, 'reviewer@grc.com', '12345a');
                              return;
                            }

                            setState(() => hasEnteredPhoneNumber = true);
                            try {
                              await FirebaseAuth.instance.verifyPhoneNumber(
                                phoneNumber: phoneNumber,
                                // Automatic handling of the SMS code on Android devices.
                                verificationCompleted: (PhoneAuthCredential credential) async =>
                                    await _signInWIthPhoneCredential(credential),
                                // Handle failure events such as invalid phone numbers or whether the SMS quota has been exceeded.
                                verificationFailed: (FirebaseAuthException e) {
                                  setState(() {
                                    hasEnteredPhoneNumber = false;
                                    hasVerificationCode = false;
                                  });
                                  alert(
                                    context: context,
                                    title: 'Phone Number Error'.tr(ko: '전화번호 오류'),
                                    message: _getErrorCodeMessage(e),
                                  );
                                },
                                // Handle when a code has been sent to the device from Firebase, used to prompt users to enter the code.
                                codeSent: (String verificationId, int? resendToken) async {
                                  setState(() {
                                    hasVerificationCode = true;
                                    this.verificationId = verificationId;
                                    this.resendToken = resendToken;
                                  });
                                },
                                // On Android devices which support automatic SMS code resolution,
                                // this handler will be called if the device has not automatically
                                // resolved an SMS message within a certain timeframe (default is 30 sec).
                                // Once the timeframe has passed, the device will no longer attempt
                                // to resolve any incoming messages.
                                codeAutoRetrievalTimeout: (String verificationId) async {
                                  // Auto-resolution timed out.
                                  setState(() => this.verificationId = verificationId);
                                },
                              );
                            } catch (e) {
                              if (!mounted) return;
                              setState(() {
                                hasEnteredPhoneNumber = false;
                                hasVerificationCode = false;
                              });
                              if (!mounted) return;
                              alert(
                                context: context,
                                title: 'Phone Number Error'.tr(ko: '전화번호 오류'),
                                message: e.toString(),
                              );
                            }
                          },
                        ),
                      ),
                    ]
                  ],
                  // when I make a mistake on phone number
                  if (hasEnteredPhoneNumber && hasVerificationCode) ...[
                    LeftPadding(
                      child: TextButton(
                        style: TextButton.styleFrom(minimumSize: const Size(50, 30)),
                        onPressed: () {
                          _smsCodeController.clear();
                          setState(() {
                            hasEnteredPhoneNumber = false;
                            hasVerificationCode = false;
                          });
                        },
                        child: Text(
                          'Change the Phone Number'.tr(ko: '전화번호 변경 하기'),
                          style: labelMedium.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ),
                    ),
                    spaceXs,
                  ] else
                    spaceMd,
                  if (hasEnteredPhoneNumber) ...[
                    Text('3. Verify'.tr(ko: 'SMS 코드 입력'), style: _stepLabelStyle),
                    spaceMd,
                    Center(
                      child: hasVerificationCode
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                LeftPadding(
                                  child: TextField(
                                    key: const Key('EntrySmsCodeField'),
                                    enabled: !waitingForSmsCode,
                                    controller: _smsCodeController,
                                    decoration: InputDecoration(
                                      labelText: 'Enter SMS Code'.tr(ko: 'SMS 코드 입력'),
                                      labelStyle: Theme.of(context).textTheme.labelMedium,
                                    ),
                                    autofocus: true,
                                    keyboardType: TextInputType.number,
                                    inputFormatters: <TextInputFormatter>[
                                      FilteringTextInputFormatter.digitsOnly
                                    ], // Only numbers can be entered
                                  ),
                                ),
                                spaceXs,
                                if (waitingForSmsCode) ...[
                                  spaceXs,
                                  const Center(
                                    child: CircularProgressIndicator(),
                                  )
                                ] else
                                  LeftPadding(
                                    child: ElevatedButton(
                                      key: const Key('EntryVerifySmsCodeButton'),
                                      onPressed: () async {
                                        setState(() => waitingForSmsCode = true);
                                        await _verifySmsCode();
                                        if (!mounted) return;
                                        setState(() => waitingForSmsCode = false);
                                      },
                                      child: Center(
                                        child: Text('Verify Code'.tr(ko: '코드 확인')),
                                      ),
                                    ),
                                  ),
                              ],
                            )
                          : const CircularProgressIndicator(),
                    ),
                  ],
                ],
              ),
          ],
        ),
      ),
    );
  }

  Future _verifySmsCode() async {
    if (_smsCodeController.text.trim().isEmpty) {
      alert(
        context: context,
        title: 'SMS Empty'.tr(ko: 'SMS 코드가 비어 있습니다'),
        message: 'SMS Code is empty. Please enter the SMS Code.'.tr(ko: 'SMS 코드를 입력하세요'),
      );
      return;
    }
    setState(() => waitingForSmsCode = true);
    try {
      // Create a PhoneAuthCredential with the code
      PhoneAuthCredential phoneAuthCredential =
          PhoneAuthProvider.credential(verificationId: verificationId!, smsCode: _smsCodeController.text);
      // Sign the user in (or link) with the credential
      await _signInWIthPhoneCredential(phoneAuthCredential);
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      alert(context: context, title: 'Invalid Code'.tr(ko: '유효하지 않은 코드'), message: _getErrorCodeMessage(e));
    } catch (e) {
      // For other errors that is not handled under FirebaseAuthException
      if (!mounted) return;
      alert(context: context, title: 'Invalid Code'.tr(ko: '유효하지 않은 코드'), message: e.toString());
    } finally {
      setState(() => waitingForSmsCode = false);
    }
  }

  Future<void> _signInWIthPhoneCredential(PhoneAuthCredential credential) async {
    await FirebaseAuth.instance.signInWithCredential(credential);
    subscribeUserTypeTopic();
    if (!mounted) return;
    context.go(HomeScreen.routeName);
  }

  String _getErrorCodeMessage(FirebaseException e) {
    if (e.code == 'invalid-verification-code') {
      return 'The verification code entered was invalid. Please enter the valid code.'.tr(ko: '유효하지 않은 코드가 입력되었습니다');
    }
    if (e.code == 'invalid-phone-number') {
      return 'The provided phone number is not valid.'.tr(ko: '유효하지 않은 전화번호입니다');
    }
    return e.message ?? 'Unknown Error';
  }
}

class LeftPadding extends StatelessWidget {
  const LeftPadding({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: sm),
      child: child,
    );
  }
}
