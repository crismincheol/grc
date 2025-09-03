import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/enums/school.dart';
import 'package:grc/enums/sport.dart';
import 'package:grc/enums/user_type.enum.dart';
import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/page_padding.dart';
import 'package:grc/widgets/profile.followers_followers_likers.dart';

class ProfileDetailsColumn extends StatelessWidget {
  const ProfileDetailsColumn({
    super.key,
    required this.athlete,
  });

  final Athlete athlete;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        spaceMd,
        PagePadding.sm(
          child: Text(
            athlete.user.name,
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: md,
              height: 0.9,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        spaceXxs,
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            children: [
              TextSpan(
                text: (UserType.name[athlete.user.type] ?? '').toUpperCase(),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSecondaryContainer,
                    ),
              ),
              if (athlete.user.type.isNotEmpty &&
                  athlete.user.age != 0 &&
                  athlete.user.birthYear != 0 &&
                  athlete.user.gender.isNotEmpty)
                TextSpan(
                  text: '  ',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSecondaryContainer,
                      ),
                ),
              TextSpan(
                text: athlete.user.age != 0 && athlete.user.birthYear != 0 && athlete.user.gender.isNotEmpty
                    ? '${athlete.user.age}/${athlete.user.gender} '
                    : '',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSecondaryContainer,
                    ),
              ),
            ],
          ),
        ),
        if (athlete.sport != null) ...[
          spaceXl,
          PagePadding.xl(
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: Sport.displayName[athlete.sport]!.toUpperCase(),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  if (athlete.isPlayer) ...[
                    TextSpan(
                      text: ' | ',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                          ),
                    ),
                    ...athlete.positionsToStringList
                        .map((e) => TextSpan(
                              children: [
                                TextSpan(
                                  text: e,
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(),
                                ),
                                TextSpan(
                                  text: e == athlete.positionsToStringList.last ? '' : ' • ',
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                        color: Theme.of(context).colorScheme.primary,
                                        fontWeight: FontWeight.w900,
                                      ),
                                ),
                              ],
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(),
                            ))
                        .toList(),
                  ],
                  if (athlete.isCoach) ...[
                    TextSpan(
                      text: ' | ',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                          ),
                    ),
                    athlete.coachPosition != null
                        ? TextSpan(
                            text: Sport.coachPositionName[athlete.coachPosition],
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(),
                          )
                        : const TextSpan(),
                  ],
                ],
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
        if (athlete.isPlayer) ...[
          spaceLg,
          if (athlete.schoolLevel != null)
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text('School Level'.tr(ko: '학교 레벨'), style: Theme.of(context).textTheme.labelSmall),
                spaceXs,
                Text(
                  School.level[(athlete.schoolLevel ?? '')]?.displayName ?? '',
                  textAlign: TextAlign.start,
                  style: textTheme.titleLarge,
                ),
                Text(
                  'Grade ${athlete.schoolGrade ?? ''}'.tr(ko: '학년 ${athlete.schoolGrade ?? ''}'),
                  textAlign: TextAlign.start,
                  style: textTheme.bodySmall,
                ),
              ],
            ),
        ],
        if (athlete.isCoach) ...[
          spaceXl,
          if (athlete.school != null)
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text('School'.tr(ko: '학교'), style: Theme.of(context).textTheme.labelSmall),
                spaceXs,
                Text(
                  athlete.school ?? '',
                  textAlign: TextAlign.start,
                  style: textTheme.titleLarge,
                ),
                Text(
                  athlete.city ?? '',
                  textAlign: TextAlign.start,
                  style: textTheme.bodySmall,
                ),
              ],
            ),
        ],
        const SizedBox(height: sizeLg),
        ProfileFollowersFollowingLikers(user: athlete.user),
        spaceSm,
      ],
    );
  }
}
