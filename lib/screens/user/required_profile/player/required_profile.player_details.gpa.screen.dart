import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';
import 'package:grc/screens/user/required_profile/player/required_profile.player_details.school_grade_level.screen.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/grc_text_input.dart';
import 'package:grc/widgets/page_padding.dart';
import 'package:grc/widgets/grc.sliver.scroll_view.dart';

class RequiredProfilePlayerDetailsGpaScreen extends StatefulWidget {
  static const String routeName = '/required_player_details_gpa';
  const RequiredProfilePlayerDetailsGpaScreen({super.key, this.thisScreenOnly = false});

  final bool thisScreenOnly;

  @override
  State<RequiredProfilePlayerDetailsGpaScreen> createState() => _RequiredProfilePlayerDetailsGpaScreenState();
}

class _RequiredProfilePlayerDetailsGpaScreenState extends State<RequiredProfilePlayerDetailsGpaScreen> {
  final gpaController = TextEditingController();
  final gpaFocus = FocusNode();

  Athlete? myAthleteData;

  @override
  void dispose() {
    gpaController.dispose();
    gpaFocus.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    gpaFocus.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return GrcSliverScrollView(
      title: 'GPA'.tr(ko: '학점'),
      child: PagePadding.xl(
        child: MyDoc(
          builder: (u) {
            final myAthleteData = Athlete.fromUser(u);
            gpaController.text = myAthleteData.gpa ?? '';
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                spaceXxl,
                spaceLg,
                GrcTextInput(
                  controller: gpaController,
                  label: 'GPA'.tr(ko: '학점'),
                  hintText: 'Input GPA...'.tr(ko: '학점을 입력하세요'),
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  focusNode: gpaFocus,
                ),
                // Final save button.
                spaceLg,
                spaceXxl,
                spaceXl,
                ElevatedButton(
                  child: Text('CONTINUE'.tr(ko: '계속하기')),
                  onPressed: () async {
                    final updateData = {'gpa': gpaController.text};
                    if (myAthleteData.gpa == null && gpaController.text.isEmpty) {
                      toast(title: 'GPA Missing'.tr(ko: '학점을 누락'), message: 'Please input GPA'.tr(ko: '학점을 입력하세요'));
                      return;
                    }
                    if ([null, ''].contains(myAthleteData.gpa) && gpaController.text.isEmpty) {
                      toast(title: 'No Update'.tr(ko: '변경사항이 없습니다'), message: 'No update needed'.tr(ko: '변경사항이 없습니다'));
                      return;
                    }
                    await my?.update(extra: updateData);
                    if (!mounted) return;
                    if (widget.thisScreenOnly) {
                      context.pop();
                      return;
                    }
                    context.push(RequiredProfilePlayerDetailsSchoolGradeLevelScreen.routeName);
                  },
                ),
                spaceSm,
                TextButton(
                  onPressed: () => context.push(RequiredProfilePlayerDetailsSchoolGradeLevelScreen.routeName),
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
      ),
    );
  }
}
