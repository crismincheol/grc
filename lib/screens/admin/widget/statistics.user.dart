import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/enums/user_type.enum.dart';
import 'package:grc/global.dart';
import 'package:grc/screens/admin/widget/statistics.title_count.dart';
import 'package:grc/services/translation.service.dart';

class StatisticsUser extends StatelessWidget {
  const StatisticsUser({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: userCol.get().then((res) {
        int coach = 0;
        int maleCoach = 0;
        int femaleCoach = 0;
        int player = 0;
        int malePlayer = 0;
        int femalePlayer = 0;
        int follower = 0;
        int disabled = 0;

        for (final u in res.docs) {
          User user = User.fromDocumentSnapshot(u);
          if (user.type == UserType.coach) {
            coach++;
            if (user.gender == Gender.F.name) femaleCoach++;
            if (user.gender == Gender.M.name) maleCoach++;
          } else if (user.type == UserType.player) {
            player++;
            if (user.gender == Gender.F.name) femalePlayer++;
            if (user.gender == Gender.M.name) malePlayer++;
          }
          if (user.isDisabled == true) disabled++;

          follower += user.followers.length;
        }

        return {
          'coach': coach,
          'maleCoach': maleCoach,
          'femaleCoach': femaleCoach,
          'player': player,
          'malePlayer': malePlayer,
          'femalePlayer': femalePlayer,
          'follower': follower,
          'total': res.docs.length,
          'disabled': disabled,
        };
      }),
      builder: (_, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator.adaptive());
        }
        if (snapshot.hasError) {
          return Text('Error; ${snapshot.error.toString()}');
        }

        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                    child: StatisticsTitleCount(
                  title: 'Users'.tr(ko: '사용자'),
                  count: snapshot.data?['total'] ?? 0,
                )),
                spaceSm,
                Expanded(
                    child: StatisticsTitleCount(
                  title: 'Coach'.tr(ko: '코치'),
                  count: snapshot.data?['coach'] ?? 0,
                )),
                spaceSm,
                Expanded(
                    child: StatisticsTitleCount(
                  title: 'Player'.tr(ko: '플레이어'),
                  count: snapshot.data?['player'] ?? 0,
                )),
              ],
            ),
            spaceSm,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                    child: StatisticsTitleCount(
                  title: 'Male Coach'.tr(ko: '남성 코치'),
                  count: snapshot.data?['maleCoach'] ?? 0,
                )),
                spaceSm,
                Expanded(
                    child: StatisticsTitleCount(
                  title: 'Female Coach'.tr(ko: '여성 코치'),
                  count: snapshot.data?['femaleCoach'] ?? 0,
                )),
              ],
            ),
            spaceSm,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                    child: StatisticsTitleCount(
                  title: 'Male Player'.tr(ko: '남성 플레이어'),
                  count: snapshot.data?['malePlayer'] ?? 0,
                )),
                spaceSm,
                Expanded(
                    child: StatisticsTitleCount(
                  title: 'Female Player'.tr(ko: '여성 플레이어'),
                  count: snapshot.data?['femalePlayer'] ?? 0,
                )),
              ],
            ),
            spaceSm,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: StatisticsTitleCount(
                    title: 'Enable User'.tr(ko: '사용 가능한 사용자'),
                    count: (snapshot.data?['total'] ?? 0) - (snapshot.data?['disabled'] ?? 0),
                  ),
                ),
                spaceSm,
                Expanded(
                    child: StatisticsTitleCount(
                  title: 'Disabled User'.tr(ko: '사용 불가능한 사용자'),
                  count: snapshot.data?['disabled'] ?? 0,
                )),
                spaceSm,
                Expanded(
                    child: StatisticsTitleCount(
                  title: 'No of followers'.tr(ko: '팔로워 수'),
                  count: snapshot.data?['follower'] ?? 0,
                )),
              ],
            ),
          ],
        );
      },
    );
  }
}
