import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/enums/sport.dart';
import 'package:grc/enums/user_type.enum.dart';

import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/group_buttons.dart';
import 'package:grc/widgets/page_padding.dart';
import 'package:grc/widgets/grc.sliver.scroll_view.dart';

class ProfileUpdatePositionScreen extends StatefulWidget {
  static const String routeName = '/profile_update_positions';
  const ProfileUpdatePositionScreen({super.key});

  @override
  State<ProfileUpdatePositionScreen> createState() => _ProfileUpdatePositionScreenState();
}

class _ProfileUpdatePositionScreenState extends State<ProfileUpdatePositionScreen> {
  Athlete? myAthleteData;

  bool get canProceed =>
      myAthleteData?.user.type == UserType.player &&
      myAthleteData?.isPitcher == true &&
      myAthleteData?.pitcherHandIndex == -1;

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GrcSliverScrollView(
      title: "Positions".tr(ko: "포지션"),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: sm),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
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
                onLoading: myAthleteData == null
                    ? const CircularProgressIndicator.adaptive()
                    : showPlayerPositionForm(context),
              ),

              /// Final save button.
              spaceXxl,
              MyDoc(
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
                      if (u.type == UserType.player &&
                          (athlete.positions.isEmpty ||
                              (athlete.positions.contains('pitcher') && athlete.pitcherHandIndex == -1))) {
                        toast(title: 'Incomplete!', message: 'Please complete filling out positions.');
                        return;
                      }
                      if (!mounted) return;
                      context.pop();
                    },
                  );
                },
              ),
              spaceXl,
            ],
          ),
        ),
      ),
    );
  }

  Column showPlayerPositionForm(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        spaceMd,
        spaceXs,
        PagePadding(
          child: Text(
            'Choose your position. You can choose multiple positions.'.tr(ko: '포지션을 선택하세요. 하나 이상의 포지션을 선택할 수 있습니다.'),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onBackground.withAlpha(150),
                  fontSize: fsSm,
                  letterSpacing: 0.05,
                ),
          ),
        ),
        PagePadding(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: (Sport.playerPositions[myAthleteData?.sport] ?? [])
                .map((e) => InkWell(
                      child: Row(
                        children: [
                          Checkbox(
                            value: myAthleteData?.positions.contains(e) ?? false,
                            onChanged: (value) {
                              if (value == null) return;
                              myAthleteData!.setPosition(e);
                            },
                          ),
                          Text(Sport.positionName[e] ?? ''),
                        ],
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
              spaceSm,
              PagePadding(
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
                margin: const EdgeInsets.only(left: 20),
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
