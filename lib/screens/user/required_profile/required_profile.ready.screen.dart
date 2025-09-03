import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/global.dart';
import 'package:grc/screens/home/home.screen.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/bottom_athlete_hub_text.dart';
import 'package:grc/widgets/page_padding.dart';
import 'package:grc/widgets/registration.app_bar.dart';
import 'package:rxdart/rxdart.dart';

class RequiredProfileReadyScreen extends StatefulWidget {
  static const String routeName = '/required_profile_ready';
  const RequiredProfileReadyScreen({super.key});

  @override
  State<RequiredProfileReadyScreen> createState() =>
      _RequiredProfileReadyScreenState();
}

class _RequiredProfileReadyScreenState
    extends State<RequiredProfileReadyScreen> {
  final BehaviorSubject<double> _progress = BehaviorSubject<double>.seeded(0);
  Timer? timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    timer?.cancel();
    _progress.isClosed ? null : _progress.close();
    super.dispose();
  }

  void startTimer() {
    timer = Timer.periodic(
      const Duration(milliseconds: 25),
      (Timer timer) {
        if (_progress.value >= 1) {
          context.go(HomeScreen.routeName);
          timer.cancel();
          return;
        }
        _progress.add(_progress.value + 0.008);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: RegistrationAppBar(title: "Account Ready".tr(ko: "완료")),
      body: PagePadding(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              Text(
                "You're all set!".tr(ko: "프로필이 완성되었습니다."),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context)
                          .colorScheme
                          .onBackground
                          .withAlpha(150),
                    ),
              ),
              Text(
                "You can start using the app now.".tr(ko: "이제 앱을 사용할 수 있습니다."),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context)
                          .colorScheme
                          .onBackground
                          .withAlpha(150),
                    ),
              ),
              spaceXl,
              StreamBuilder(
                stream: _progress.stream,
                builder: (context, snapshot) =>
                    CircularProgressIndicator(value: snapshot.data),
              ),
              spaceXxl,
              ElevatedButton(
                key: const Key('ReadyGoButton'),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: md),
                  child: Text("GO".tr(ko: '진행하다')),
                ),
                onPressed: () {
                  timer?.cancel();
                  _progress.isClosed ? null : _progress.close();
                  context.go(HomeScreen.routeName);
                },
              ),
              spaceSm,
              const Spacer(),
              const BottomAthleteHubText(),
            ],
          ),
        ),
      ),
    );
  }
}
