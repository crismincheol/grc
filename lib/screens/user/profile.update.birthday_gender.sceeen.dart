import 'package:fireflutter/fireflutter.dart' hide Gender;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/page_padding.dart';
import 'package:grc/widgets/grc.sliver.scroll_view.dart';

class ProfileUpdateBirthdayGender extends StatefulWidget {
  static const String routeName = '/update_birthday_gender';
  const ProfileUpdateBirthdayGender({super.key});

  @override
  State<ProfileUpdateBirthdayGender> createState() => _ProfileUpdateBirthdayGenderState();
}

class _ProfileUpdateBirthdayGenderState extends State<ProfileUpdateBirthdayGender> {
  String gender = '';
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
  EdgeInsets get paddingHorizontal => const EdgeInsets.symmetric(horizontal: (xl + xs));

  @override
  void initState() {
    super.initState();
    UserService.instance.get(myUid!, reload: true).then((user) {
      if (user == null) return;
      if (!['M', 'F'].contains(user.gender)) return;
      final athelte = Athlete.fromUser(user);
      setState(() {
        gender = user.gender;
        day = athelte.user.birthDay;
        month = athelte.user.birthMonth;
        year = athelte.user.birthYear;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return GrcSliverScrollView(
      title: "Edit Birthday and Gender".tr(ko: '생일과 성별 편집'),
      child: MyDoc(
        builder: (u) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              PagePadding.xl(
                child: Text(
                  'Edit your Gender'.tr(ko: '성별 편집'),
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: Theme.of(context).colorScheme.onBackground.withAlpha(150),
                      ),
                ),
              ),
              spaceXs,
              PagePadding.xl(
                child: Row(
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
              ),
              spaceSm,
              InkWell(
                child: PagePadding.xl(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      spaceMd,
                      Text(
                        'Edit your Birthday'.tr(ko: '생년월일'),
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
                    initialDate: DateTime(
                      year > 0 ? year : dateNow.year - 18,
                      month > 0 ? month : dateNow.month,
                      day > 0 ? day : dateNow.day,
                    ),
                    // means at most 50 years old
                    firstDate: DateTime(dateNow.year - 50),
                    // means at least around 3 years old
                    lastDate: DateTime(dateNow.year - 3, 12, 31),
                  );
                  if (birthday == null) return;
                  setState(() {
                    day = birthday.day;
                    month = birthday.month;
                    year = birthday.year;
                  });
                  u.update(
                    birthMonth: birthday.month,
                    birthDay: birthday.day,
                    birthYear: birthday.year,
                  );
                },
              ),
              spaceXl,
              PagePadding.xl(
                child: ElevatedButton(
                  key: const Key('ContinueRequiredGender'),
                  onPressed: () => context.pop(),
                  child: Center(child: Text('CONTINUE'.tr(ko: '계속하기'))),
                ),
              ),
              spaceXl,
            ],
          );
        },
      ),
    );
  }

  void _setAsMale() {
    setState(() => gender = 'M');
    _setGender();
  }

  void _setAsFemale() {
    setState(() => gender = 'F');
    _setGender();
  }

  void _setGender() async {
    if (gender == '') {
      toast(title: 'Missing Gender', message: "Please choose your gender".tr(ko: '성별을 선택하세요'));
      return;
    }
    await my?.update(gender: gender);
  }
}
