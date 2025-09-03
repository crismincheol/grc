import 'package:flutter/material.dart';
import 'package:grc/widgets/bottom_athlete_hub_text.dart';
import 'package:grc/widgets/registration.app_bar.dart';

class GrcSliverScrollView extends StatelessWidget {
  const GrcSliverScrollView({
    super.key,
    required this.title,
    required this.child,
  });

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        physics: const ClampingScrollPhysics(),
        slivers: <Widget>[
          SliverList(
            delegate: SliverChildListDelegate([
              RegistrationAppBar(title: title),
              child,
            ]),
          ),
          const SliverFillRemaining(
            hasScrollBody: false,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  BottomAthleteHubText(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
