import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';
import 'package:grc/screens/user/required_profile/required_profile.birthday.screen.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/page_padding.dart';
import 'package:grc/widgets/grc.sliver.scroll_view.dart';

class RequiredProfileGenderScreen extends StatefulWidget {
  static const String routeName = '/required_profile_gender';
  const RequiredProfileGenderScreen({super.key});

  @override
  State<RequiredProfileGenderScreen> createState() => _RequiredProfileGenderScreenState();
}

class _RequiredProfileGenderScreenState extends State<RequiredProfileGenderScreen> {
  String gender = '';

  @override
  void initState() {
    super.initState();
    UserService.instance.get(myUid!, reload: true).then((user) {
      if (user == null) return;
      if (!['M', 'F'].contains(user.gender)) return;
      setState(() => gender = user.gender);
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GrcSliverScrollView(
      title: "Select Your Gender".tr(ko: '성별을 선택하세요'),
      child: PagePadding.xl(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            spaceXxl,
            Row(
              children: [
                const Spacer(),
                // Male
                InkWell(
                  onTap: () {
                    _setAsMale();
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(sm),
                    child: Column(
                      children: [
                        SizedBox(
                          width: 88,
                          height: 88,
                          child: IconButton(
                            onPressed: () {
                              _setAsMale();
                            },
                            icon: const FaIcon(FontAwesomeIcons.person),
                            iconSize: 48,
                            style: ButtonStyle(
                              iconColor: MaterialStateProperty.all(gender == 'M'
                                  ? onPrimary
                                  : Theme.of(context).colorScheme.onBackground.withAlpha(125)),
                              backgroundColor: MaterialStateProperty.all(
                                gender == 'M' ? primary : Theme.of(context).colorScheme.onBackground.withAlpha(25),
                              ),
                              shape: MaterialStateProperty.all(const CircleBorder()),
                            ),
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Radio(
                              value: 'M',
                              groupValue: gender,
                              onChanged: (String? value) {
                                if (value != null) {
                                  _setAsMale();
                                }
                              },
                              fillColor: MaterialStateProperty.resolveWith((states) {
                                if (states.contains(MaterialState.selected)) {
                                  return primary;
                                } else {
                                  return Theme.of(context).colorScheme.onBackground.withAlpha(80);
                                }
                              }),
                              visualDensity: VisualDensity.compact,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: sizeSm),
                              child: Text(
                                'Male'.tr(ko: '남성'),
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: gender == 'M'
                                          ? primary
                                          : Theme.of(context).colorScheme.onBackground.withAlpha(125),
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                // Female
                InkWell(
                  onTap: () {
                    _setAsFemale();
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(sm),
                    child: Column(
                      children: [
                        SizedBox(
                          width: 88,
                          height: 88,
                          child: IconButton(
                            onPressed: () {
                              _setAsFemale();
                            },
                            icon: const FaIcon(FontAwesomeIcons.personDress),
                            iconSize: 48,
                            style: ButtonStyle(
                              iconColor: MaterialStateProperty.all(gender == 'F'
                                  ? onPrimary
                                  : Theme.of(context).colorScheme.onBackground.withAlpha(125)),
                              backgroundColor: MaterialStateProperty.all(
                                gender == 'F' ? primary : Theme.of(context).colorScheme.onBackground.withAlpha(25),
                              ),
                              shape: MaterialStateProperty.all(const CircleBorder()),
                            ),
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Radio(
                              value: 'F',
                              groupValue: gender,
                              onChanged: (String? value) {
                                if (value != null) {
                                  _setAsFemale();
                                }
                              },
                              fillColor: MaterialStateProperty.resolveWith((states) {
                                if (states.contains(MaterialState.selected)) {
                                  return primary;
                                } else {
                                  return Theme.of(context).colorScheme.onBackground.withAlpha(80);
                                }
                              }),
                              visualDensity: VisualDensity.compact,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: sizeSm),
                              child: Text(
                                'Female'.tr(ko: '여성'),
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: gender == 'F'
                                          ? primary
                                          : Theme.of(context).colorScheme.onBackground.withAlpha(125),
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
              ],
            ),
            spaceXl,
            spaceMd,
            ElevatedButton(
              key: const Key('ContinueRequiredGender'),
              onPressed: () => _setGender(),
              child: Center(child: Text('CONTINUE'.tr(ko: '계속하기'))),
            ),
            spaceSm,
            TextButton(
              key: const Key('SkipGender'),
              onPressed: () => context.push(RequiredProfileBirthdayScreen.routeName),
              child: Center(
                child: Text(
                  "SKIP".tr(ko: '건너뛰기'),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onBackground.withAlpha(125),
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
            ),
            spaceSm,
          ],
        ),
      ),
    );
  }

  void _setAsMale() {
    setState(() => gender = 'M');
  }

  void _setAsFemale() {
    setState(() => gender = 'F');
  }

  void _setGender() async {
    if (gender == '') {
      toast(title: 'Missing Gender', message: "Please choose your gender".tr(ko: '성별을 선택하세요'));
      return;
    }
    context.push(RequiredProfileBirthdayScreen.routeName);
    await my?.update(gender: gender);
  }
}
