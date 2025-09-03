import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/enums/league.dart';
import 'package:grc/enums/sport.dart';
import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';
import 'package:grc/screens/user/required_profile/required_profile.ready.screen.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/grc_text_input.dart';
import 'package:grc/widgets/group_buttons.dart';
import 'package:grc/widgets/page_padding.dart';
import 'package:grc/widgets/grc.sliver.scroll_view.dart';

class RequiredProfileCoachDetailsScreen extends StatefulWidget {
  static const String routeName = '/required_coach_details';
  const RequiredProfileCoachDetailsScreen({super.key});

  @override
  State<RequiredProfileCoachDetailsScreen> createState() => _RequiredProfileCoachDetailsScreenState();
}

class _RequiredProfileCoachDetailsScreenState extends State<RequiredProfileCoachDetailsScreen> {
  final schoolController = TextEditingController();
  final cityController = TextEditingController();

  final schoolFocus = FocusNode();
  final cityFocus = FocusNode();

  String get incompleteMessage => 'Please complete filling out the form.'.tr(ko: "양식을 작성해 주세요.");

  User? myData;
  Athlete? myAthleteData;

  bool get hasCoachPosition => Sport.coachPosition.contains(myAthleteData?.coachPosition);
  bool get hasSport => Sport.values.contains(myAthleteData?.sport);
  bool get hasLeague => League.values.contains(myAthleteData?.league);
  bool get hasSchool => schoolController.text.isNotEmpty;
  bool get hasCity => cityController.text.isNotEmpty;

  @override
  void initState() {
    super.initState();
    _userSchoolCityInit();
  }

  _userSchoolCityInit() {
    if (!mounted) return;
    if (my == null) return;
    final athlete = Athlete.fromUser(my!);
    setState(() {
      myAthleteData = athlete;
      schoolController.text = athlete.school ?? '';
      cityController.text = athlete.city ?? '';
    });
  }

  @override
  void dispose() {
    schoolController.dispose();
    cityController.dispose();
    schoolFocus.dispose();
    cityFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GrcSliverScrollView(
      title: 'Coach Details'.tr(ko: "코치 정보"),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          spaceMd,
          PagePadding.xl(
            child: Text(
              'Choose your coach position'.tr(ko: "코치 포지션을 선택하세요"),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onBackground.withAlpha(150),
                  ),
              textAlign: TextAlign.start,
            ),
          ),
          spaceSm,
          MyDoc(
            builder: (u) {
              myData = u;
              final c = Athlete.fromUser(u);
              myAthleteData = c;
              return GroupButtons(
                values: Sport.coachPosition,
                displayNames: Sport.coachPositionName,
                groupValue: myAthleteData?.coachPosition,
                onTap: (value) {
                  myData!.update(extra: {'coachPosition': value});
                },
                runSpacing: xs,
                margin: const EdgeInsets.only(left: xl),
              );
            },
          ),
          spaceXs,
          MyDoc(
            builder: (user) {
              if (!hasCoachPosition) return const SizedBox.shrink();
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  spaceXl,
                  PagePadding.xl(
                    child: Text(
                      'Input school name and its place'.tr(ko: "학교 이름과 위치를 입력하세요"),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onBackground.withAlpha(150),
                          ),
                    ),
                  ),
                  spaceSm,
                  PagePadding.xl(
                    child: GrcTextInput(
                      controller: schoolController,
                      label: 'School'.tr(ko: "학교"),
                      hintText: "Input your school name...".tr(ko: "학교 이름을 입력하세요."),
                      focusNode: schoolFocus,
                      onChanged: (value) => setState(() {}),
                    ),
                  ),
                  spaceSm,
                  PagePadding.xl(
                    child: GrcTextInput(
                      controller: cityController,
                      label: 'City'.tr(ko: "도시"),
                      hintText: "Input the city name of the school.".tr(ko: "학교의 도시 이름을 입력하세요."),
                      focusNode: cityFocus,
                      onChanged: (value) => setState(() {}),
                    ),
                  ),
                ],
              );
            },
          ),
          MyDoc(
            builder: (user) {
              if (hasCoachPosition && hasSchool && hasCity) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    spaceXl,
                    PagePadding.xl(
                      child: Text(
                        'I am a coach of... (Choose your sport)'.tr(ko: "나는... (스포츠 선택)"),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context).colorScheme.onBackground.withAlpha(150),
                            ),
                      ),
                    ),
                    spaceSm,
                    GroupButtons(
                      values: Sport.values,
                      displayNames: Sport.displayName,
                      groupValue: myAthleteData?.sport,
                      onTap: (sport) {
                        myAthleteData?.setSport(sport);
                      },
                      runSpacing: xs,
                      margin: const EdgeInsets.only(left: xl),
                      tail: spaceSm,
                    ),
                  ],
                );
              } else {
                return const SizedBox.shrink();
              }
            },
          ),
          MyDoc(builder: (user) {
            if (hasCoachPosition && hasSchool && hasCity && hasSport) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  spaceXl,
                  PagePadding.xl(
                    child: Text(
                      'My League is...'.tr(ko: "나의 리그는..."),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onBackground.withAlpha(150),
                          ),
                    ),
                  ),
                  spaceSm,
                  GroupButtons.wrap(
                    values: League.values,
                    groupValue: myAthleteData?.league,
                    onTap: (league) {
                      myData!.update(
                        extra: {'league': league},
                      );
                    },
                    runSpacing: xs,
                    margin: const EdgeInsets.only(left: xl),
                  ),
                ],
              );
            } else {
              return const SizedBox.shrink();
            }
          }),
          spaceXl,
          spaceLg,
          MyDoc(
            builder: (u) {
              final coach = Athlete.fromUser(u);
              if (hasCoachPosition && hasSport && hasLeague && hasSchool && hasCity) {
                return PagePadding.xl(
                  child: ElevatedButton(
                    key: const Key('SaveCoachDetailsButton'),
                    child: const Center(child: Text('SAVE')),
                    onPressed: () async {
                      if (coach.coachPosition == null) {
                        toast(title: 'Missing "Position"!'.tr(ko: '"위치"가 누락되었습니다.'), message: incompleteMessage);
                        return;
                      }
                      if (schoolController.text.isEmpty) {
                        toast(title: 'Missing "School"!', message: incompleteMessage);
                        schoolFocus.requestFocus();
                        return;
                      }
                      if (cityController.text.isEmpty) {
                        toast(title: 'Missing "School\'s City"!', message: incompleteMessage);
                        cityFocus.requestFocus();
                        return;
                      }
                      if (coach.sport == null) {
                        toast(title: 'Missing "Sport"!', message: incompleteMessage);
                        return;
                      }
                      if (coach.league == null) {
                        toast(title: 'Missing "League"!', message: incompleteMessage);
                        return;
                      }
                      final updateData = {
                        'school': schoolController.text,
                        'city': cityController.text,
                      };
                      await my?.update(extra: updateData);
                      if (!mounted) return;
                      context.go(RequiredProfileReadyScreen.routeName);
                    },
                  ),
                );
              } else {
                return const SizedBox.shrink();
              }
            },
          ),
          spaceXxl,
        ],
      ),
    );
  }
}
