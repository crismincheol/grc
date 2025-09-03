import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/enums/school.dart';

import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';
import 'package:grc/screens/user/required_profile/required_profile.ready.screen.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/group_buttons.dart';
import 'package:grc/widgets/page_padding.dart';
import 'package:grc/widgets/grc.sliver.scroll_view.dart';

class RequiredProfilePlayerDetailsSchoolGradeLevelScreen extends StatelessWidget {
  static const String routeName = '/required_player_details_school_grade_level';
  const RequiredProfilePlayerDetailsSchoolGradeLevelScreen({
    super.key,
    this.thisScreenOnly = false,
  });

  final bool thisScreenOnly;

  @override
  Widget build(BuildContext context) {
    return GrcSliverScrollView(
      title: 'School Level'.tr(ko: '학교급'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          spaceLg,
          PagePadding.xl(
            child: Text(
              'School Level'.tr(ko: '학교급'),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onBackground.withAlpha(150),
                  ),
            ),
          ),
          spaceSm,
          // School Level Input
          MyDoc(
            builder: (user) {
              final athlete = Athlete.fromUser(user);
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: PagePadding.xl(
                  child: GroupButtons(
                    values: School.level.keys.toList(),
                    runSpacing: xxs,
                    // runSpacing: xl,
                    displayNames: School.level.map((key, value) => MapEntry(key, value.displayName)),
                    groupValue: athlete.schoolLevel,
                    letterSpacing: 0.05,
                    onTap: (value) {
                      if (athlete.schoolLevel == value) {
                        my?.update(extra: {
                          'schoolLevel': FieldValue.delete(),
                          'schoolGrade': FieldValue.delete(),
                        });
                      } else {
                        my?.update(extra: {
                          'schoolLevel': value,
                          'schoolGrade': FieldValue.delete(),
                        });
                      }
                    },
                  ),
                ),
              );
            },
          ),
          spaceXl,
          // Grade Level Input
          MyDoc(
            builder: (user) {
              final athlete = Athlete.fromUser(user);
              if (athlete.schoolLevel == null) {
                return const SizedBox.shrink();
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  PagePadding.xl(
                    child: Text(
                      'School Grade'.tr(ko: '학년'),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onBackground.withAlpha(150),
                          ),
                    ),
                  ),
                  spaceSm,
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: PagePadding.xl(
                      child: GroupButtons(
                        values: athlete.schoolLevelGrades,
                        runSpacing: xxs,
                        groupValue:
                            athlete.schoolGrade != null ? athlete.schoolLevelGrades[athlete.schoolGrade! - 1] : null,
                        onTap: (grade) {
                          final gradeNumber = athlete.schoolLevelGrades.indexOf(grade) + 1;
                          if (gradeNumber == (athlete.schoolGrade ?? 0)) {
                            my?.update(extra: {'schoolGrade': FieldValue.delete()});
                          } else {
                            my?.update(extra: {'schoolGrade': gradeNumber});
                          }
                        },
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
          // Final save button.
          spaceXxl,
          spaceXl,
          // const Spacer(),
          MyDoc(
            builder: (user) {
              final athlete = Athlete.fromUser(user);
              if (athlete.schoolLevel == null) {
                return const SizedBox.shrink();
              }
              if (athlete.schoolGrade == null) {
                // skip
                return PagePadding.xl(
                  child: TextButton(
                    onPressed: () => context.push(RequiredProfileReadyScreen.routeName),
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
                );
              }
              return PagePadding.xl(
                child: ElevatedButton(
                  child: Text('CONTINUE'.tr(ko: '계속하기')),
                  onPressed: () {
                    thisScreenOnly ? context.pop() : context.go(RequiredProfileReadyScreen.routeName);
                  },
                ),
              );
            },
          ),
          spaceXl,
        ],
      ),
    );
  }
}
