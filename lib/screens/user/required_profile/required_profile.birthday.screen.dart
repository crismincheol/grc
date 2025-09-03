import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';
import 'package:grc/screens/user/required_profile/required_profile.photo.screen.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/page_padding.dart';
import 'package:grc/widgets/grc.sliver.scroll_view.dart';

class RequiredProfileBirthdayScreen extends StatefulWidget {
  static const String routeName = '/required_birtday';
  const RequiredProfileBirthdayScreen({
    super.key,
  });

  @override
  State<RequiredProfileBirthdayScreen> createState() => _RequiredProfileBirthdayScreenState();
}

class _RequiredProfileBirthdayScreenState extends State<RequiredProfileBirthdayScreen> {
  int day = 0;
  int month = 0;
  int year = 0;

  List<String> months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December'
  ];

  DateTime get dateNow => DateTime.now();

  @override
  Widget build(BuildContext context) {
    return GrcSliverScrollView(
      title: "Select Your Birthday".tr(ko: '생일을 선택하세요'),
      child: MyDoc(
        builder: (u) {
          final athelte = Athlete.fromUser(u);
          day = athelte.user.birthDay;
          month = athelte.user.birthMonth;
          year = athelte.user.birthYear;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              spaceXxl,
              InkWell(
                child: PagePadding.xl(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      spaceSm,
                      Text(
                        "What's your date of birth?".tr(ko: '생년월일을 입력하세요'),
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: Theme.of(context).colorScheme.onBackground.withAlpha(150),
                            ),
                      ),
                      spaceMd,
                      Text(
                        'Select your birthday'.tr(ko: '생년월일'),
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: Theme.of(context).colorScheme.onBackground.withAlpha(150),
                            ),
                      ),
                      spaceXs,
                      Row(
                        children: [
                          Column(
                            children: [
                              spaceXxs,
                              Text(
                                [month, day, year].contains(0) ? 'MM/DD/YYYY' : '$month/$day/$year',
                                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                                      color: primary,
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          Icon(
                            Icons.calendar_today,
                            color: primary,
                            size: lg,
                          ),
                        ],
                      ),
                      spaceMd,
                    ],
                  ),
                ),
                onTap: () async {
                  final birthday = await showDatePicker(
                    context: context,
                    // by default, user is 18 years old
                    initialDate: DateTime(dateNow.year - 18, dateNow.month, dateNow.day),
                    // means at most 50 years old
                    firstDate: DateTime(dateNow.year - 50),
                    // means at least around 3 years old
                    lastDate: DateTime(dateNow.year - 3, 12, 31),
                  );
                  if (birthday == null) return;

                  u.update(
                    birthMonth: birthday.month,
                    birthDay: birthday.day,
                    birthYear: birthday.year,
                  );
                },
              ),
              spaceXxl,
              spaceXl,
              // Final save button.
              PagePadding.xl(
                child: ElevatedButton(
                  key: const Key('RequiredBirthdayNextButton'),
                  onPressed: () {
                    if ([u.birthDay, u.birthMonth, u.birthYear].contains(0)) {
                      toast(
                          title: 'Birthday Missing'.tr(ko: '생년월일 없음'),
                          message: 'Please enter your birthday'.tr(ko: '생년월일을 입력하세요'));
                      return;
                    }
                    context.push(RequiredProfilePhotoScreen.routeName);
                  },
                  child: Center(child: Text('CONTINUE'.tr(ko: '계속하기'))),
                ),
              ),
              spaceSm,
              TextButton(
                key: const Key('SkipBirthday'),
                onPressed: () => context.push(RequiredProfilePhotoScreen.routeName),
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
              spaceXl,
            ],
          );
        },
      ),
    );
  }
}
