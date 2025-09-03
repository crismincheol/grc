import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/enums/league.dart';
import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/group_buttons.dart';
import 'package:grc/widgets/page_padding.dart';
import 'package:grc/widgets/grc.sliver.scroll_view.dart';

class RequiredProfileCoachDetailsLeagueScreen extends StatelessWidget {
  static const String routeName = '/required_coach_details_league';
  const RequiredProfileCoachDetailsLeagueScreen({super.key});

  String get incompleteMessage => 'Please complete filling out the form.'.tr(ko: "양식을 작성해 주세요.");

  @override
  Widget build(BuildContext context) {
    return GrcSliverScrollView(
      title: "Coach League".tr(ko: "리그"),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            spaceXxl,
            MyDoc(builder: (user) {
              final myAthleteData = Athlete.fromUser(user);
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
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
                    spacing: xs,
                    values: League.values,
                    groupValue: myAthleteData.league,
                    onTap: (league) {
                      user.update(extra: {'league': league});
                    },
                    runSpacing: xs,
                    margin: const EdgeInsets.only(left: xl),
                  ),
                ],
              );
            }),
            spaceXxl,
            spaceXl,
            ElevatedButton(
              onPressed: () {
                if (context.mounted) context.pop();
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
