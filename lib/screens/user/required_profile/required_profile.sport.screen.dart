import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/enums/sport.dart';
import 'package:grc/enums/user_type.enum.dart';

import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';
import 'package:grc/screens/user/required_profile/player/required_profile.player_details.gpa.screen.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/group_buttons.dart';
import 'package:grc/widgets/page_padding.dart';
import 'package:grc/widgets/grc.sliver.scroll_view.dart';

class RequiredProfileSportScreen extends StatefulWidget {
  static const String routeName = '/required_player_details_sport';
  const RequiredProfileSportScreen({super.key, this.thisScreenOnly = false});

  final bool thisScreenOnly;
  @override
  State<RequiredProfileSportScreen> createState() => _RequiredProfileSportScreenState();
}

class _RequiredProfileSportScreenState extends State<RequiredProfileSportScreen> {
  Athlete? myAthleteData;

  @override
  Widget build(BuildContext context) {
    return GrcSliverScrollView(
      title: "Sport Details".tr(ko: "경기 종목"),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(
            width: double.infinity,
          ),
          PagePadding.xl(
            child: Text(
              'Choose your sport'.tr(ko: '경기 종목을 선택하세요.'),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onBackground.withAlpha(150),
                  ),
            ),
          ),
          spaceSm,
          MyDoc(
            builder: (u) {
              myAthleteData = Athlete.fromUser(u);
              return GroupButtons(
                margin: const EdgeInsets.only(left: xl),
                values: Sport.values,
                displayNames: Sport.displayName,
                groupValue: myAthleteData?.sport,
                runSpacing: 8,
                onTap: (sport) => myAthleteData!.setSport(sport),
                tail: spaceSm,
              );
            },
          ),
          if (!widget.thisScreenOnly)
            MyDoc(
              builder: (u) {
                if (u.type != UserType.player) {
                  return const SizedBox.shrink();
                }
                final player = Athlete.fromUser(u);
                myAthleteData = player;
                if (player.hasSport == false) return const SizedBox.shrink();
                if (player.sport == null) return const SizedBox.shrink();
                return showPlayerPositionForm(context);
              },
            ),
          spaceXxl,
          PagePadding.xl(
            child: MyDoc(
              builder: (u) {
                final athlete = Athlete.fromUser(u);
                if (u.type == UserType.player && athlete.isPitcher && athlete.pitcherHandIndex == -1) {
                  return const SizedBox.shrink();
                }
                return ElevatedButton(
                  child: Text('CONTINUE'.tr(ko: '계속하기')),
                  onPressed: () async {
                    if (athlete.sport == null) {
                      toast(title: 'Incomplete!', message: 'Please choose your sport.'.tr(ko: '경기 종목을 선택하세요.'));
                      return;
                    }
                    if (!widget.thisScreenOnly &&
                        u.type == UserType.player &&
                        (athlete.positions.isEmpty ||
                            (athlete.positions.contains('pitcher') && athlete.pitcherHandIndex == -1))) {
                      toast(title: 'Incomplete!', message: 'Please complete filling out positions.');
                      return;
                    }
                    if (!mounted) return;
                    if (widget.thisScreenOnly) {
                      context.pop();
                      return;
                    }
                    context.push(RequiredProfilePlayerDetailsGpaScreen.routeName);
                  },
                );
              },
            ),
          ),
          spaceXxl,
        ],
      ),
    );
  }

  Column showPlayerPositionForm(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        spaceMd,
        spaceSm,
        PagePadding.xl(
          child: Text(
            'Choose your position. You can choose multiple positions.'.tr(ko: '포지션을 선택하세요. 하나 이상의 포지션을 선택할 수 있습니다.'),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onBackground.withAlpha(150),
                  fontSize: fsSm,
                  letterSpacing: 0.05,
                ),
          ),
        ),
        PagePadding.xl(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: (Sport.playerPositions[myAthleteData?.sport] ?? [])
                .map((e) => InkWell(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          children: [
                            Checkbox(
                              visualDensity: VisualDensity.compact,
                              value: myAthleteData?.positions.contains(e) ?? false,
                              onChanged: (value) {
                                if (value == null) return;
                                myAthleteData!.setPosition(e);
                              },
                            ),
                            Text(Sport.positionName[e] ?? ''),
                          ],
                        ),
                      ),
                      onTap: () async => myAthleteData!.setPosition(e),
                    ))
                .toList(),
          ),
        ),
        if (myAthleteData?.isPitcher ?? false)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              spaceMd,
              PagePadding.xl(
                child: Text(
                  'As a pitcher, I am...'.tr(ko: '투수로서 나는...'),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onBackground.withAlpha(150),
                        fontSize: fsSm,
                        letterSpacing: 0.05,
                      ),
                ),
              ),
              spaceSm,
              GroupButtons(
                margin: const EdgeInsets.only(left: xl),
                runSpacing: 8,
                values: Sport.pitcherHandedness,
                displayNames: {
                  Sport.lhp: 'Left Handed'.tr(ko: '왼손잡이'),
                  Sport.rhp: 'Right Handed'.tr(ko: '오른손잡이'),
                },
                groupValue: myAthleteData?.pitcherHandedness,
                onTap: (hand) => myAthleteData!.setPitcherHandedness(hand),
              ),
            ],
          ),
      ],
    );
  }
}
