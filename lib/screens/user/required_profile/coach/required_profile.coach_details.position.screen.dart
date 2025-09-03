import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/enums/sport.dart';
import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/group_buttons.dart';
import 'package:grc/widgets/page_padding.dart';
import 'package:grc/widgets/grc.sliver.scroll_view.dart';

class RequiredProfileCoachDetailsPositionScreen extends StatelessWidget {
  static const String routeName = '/required_coach_details_position';
  const RequiredProfileCoachDetailsPositionScreen({super.key});

  String get incompleteMessage => 'Please complete filling out the form.'.tr(ko: "양식을 작성해 주세요.");

  @override
  Widget build(BuildContext context) {
    return GrcSliverScrollView(
      title: "Coach details screen".tr(ko: "코치 세부 정보"),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            spaceMd,
            spaceXxl,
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
                final myAthleteData = Athlete.fromUser(u);
                return GroupButtons(
                  values: Sport.coachPosition,
                  displayNames: Sport.coachPositionName,
                  groupValue: myAthleteData.coachPosition,
                  onTap: (value) {
                    u.update(extra: {'coachPosition': value});
                  },
                  runSpacing: xs,
                  margin: const EdgeInsets.only(left: xl),
                );
              },
            ),
            // const Spacer(),
            spaceXxl,
            spaceXl,
            spaceXl,
            ElevatedButton(
              onPressed: () {
                context.pop();
              },
              child: Text(
                'CONTINUE'.tr(ko: "계속"),
              ),
            ),
            spaceXl,
          ],
        ),
      ),
    );
  }
}
