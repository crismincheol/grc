import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grc/global.dart';
import 'package:grc/services/translation.service.dart';

class BottomAthleteHubText extends StatelessWidget {
  const BottomAthleteHubText({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Center(
        child: Column(
          children: [
            Text(
              "Athletes Hub ".tr(ko: '아틀리츠 허브'),
              style: GoogleFonts.tangerine(
                color:
                    Theme.of(context).colorScheme.onBackground.withAlpha(100),
                fontSize: fsXxl,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Coaches and Players".tr(ko: '코치와 플레이어'),
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Theme.of(context)
                        .colorScheme
                        .onBackground
                        .withAlpha(100),
                    fontWeight: FontWeight.w400,
                    letterSpacing: 0.01,
                  ),
            ),
            spaceMd,
            spaceXs,
          ],
        ),
      ),
    );
  }
}
