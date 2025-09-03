import 'package:cached_network_image/cached_network_image.dart';
import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/enums/sport.dart';
import 'package:grc/enums/user_type.enum.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';
import 'package:grc/screens/user/my.likers.screen.dart';
import 'package:grc/screens/user/profile.update.birthday_gender.sceeen.dart';
import 'package:grc/screens/user/profile.update.position.screen.dart';
import 'package:grc/screens/user/required_profile/coach/required_profile.coach_details.league.screen.dart';
import 'package:grc/screens/user/required_profile/coach/required_profile.coach_details.position.screen.dart';
import 'package:grc/screens/user/required_profile/coach/required_profile.coach_details.school.screen.dart';
import 'package:grc/screens/user/required_profile/player/required_profile.player_details.gpa.screen.dart';
import 'package:grc/screens/user/required_profile/required_profile.name.screen.dart';
import 'package:grc/screens/user/required_profile/required_profile.sport.screen.dart';
import 'package:grc/screens/user/required_profile/player/required_profile.player_details.school_grade_level.screen.dart';
import 'package:grc/screens/user/required_profile/required_profile.type.screen.dart';
import 'package:grc/services/translation.service.dart';
import 'package:intl/intl.dart';
import 'package:rxdart/rxdart.dart';

class ProfileScreen extends StatefulWidget {
  static const String routeName = '/new_profile';
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool editMode = false;
  final BehaviorSubject<double?> progressEvent = BehaviorSubject<double?>.seeded(null);

  Brightness get brightness => Theme.of(context).brightness;
  bool get isDarkMode => brightness == Brightness.dark;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.symmetric(vertical: xs),
          child: Image.asset(
            logoImagePath,
            width: 60,
            height: 60,
            color: isDarkMode ? Theme.of(context).colorScheme.onBackground : null,
          ),
        ),
        leadingWidth: 80,
        centerTitle: true,
        title: Text(
          "Profile".tr(ko: "프로필"),
          // style: GoogleFonts.charmonman(
          //   fontSize: fsXl,
          //   fontWeight: FontWeight.bold,
          // ),
        ),
        actions: [
          // Add edit button
          IconButton(
            onPressed: () {
              setState(() {
                editMode = !editMode;
              });
            },
            icon: Padding(
              padding: const EdgeInsets.only(
                bottom: 2.0,
                right: xs,
              ),
              child: FaIcon(
                editMode ? FontAwesomeIcons.solidPenSlash : FontAwesomeIcons.solidPen,
                size: iconLg - 3,
              ),
            ),
          ),
          IconButton(
            onPressed: () {
              context.push(MyLikersScreen.routeName);
            },
            icon: const Padding(
              padding: EdgeInsets.only(
                bottom: 2.0,
                right: 14,
              ),
              child: FaIcon(FontAwesomeIcons.lightHeart),
            ),
            visualDensity: VisualDensity.compact,
            iconSize: iconLg,
          ),
          // IconButton(
          //   onPressed: () => context.push(FeedEditScreen.routeName),
          //   icon: const Padding(
          //     padding: EdgeInsets.only(right: xs),
          //     child: FaIcon(FontAwesomeIcons.lightSquarePlus),
          //   ),
          //   iconSize: iconLg,
          // ),
        ],
      ),
      body: SingleChildScrollView(
        child: MyDoc(
          builder: (user) {
            final athlete = Athlete.fromUser(user);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(vertical: xs, horizontal: sm),
                  padding: const EdgeInsets.only(bottom: sm),
                  decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.secondary.withAlpha(20),
                      borderRadius: BorderRadius.circular(20)),
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Stack(
                            children: [
                              Container(
                                height: 220,
                                width: double.maxFinite,
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      color: Theme.of(context).colorScheme.background,
                                      width: 4,
                                    ),
                                  ),
                                ),
                                child: ClipRRect(
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(20),
                                    topRight: Radius.circular(20),
                                  ),
                                  child: user.stateImageUrl.isNotEmpty
                                      ? Stack(
                                          fit: StackFit.expand,
                                          children: [
                                            CachedNetworkImage(
                                              imageUrl: user.stateImageUrl,
                                              fit: BoxFit.cover,
                                              errorWidget: (context, url, error) {
                                                return Container(
                                                  color: Theme.of(context).colorScheme.primary,
                                                );
                                              },
                                            ),
                                            GradientBox(
                                              height: 200,
                                              colors: [
                                                Colors.black.withAlpha(150),
                                                Colors.black.withAlpha(100),
                                                Colors.black.withAlpha(30),
                                                Colors.transparent,
                                              ],
                                            ),
                                          ],
                                        )
                                      : Container(
                                          color: Theme.of(context).colorScheme.primary,
                                        ),
                                ),
                              ),
                              Positioned(
                                right: 0,
                                child: Padding(
                                  padding: const EdgeInsets.all(xs),
                                  child: editMode == true
                                      ? IconButton(
                                          icon: const FaIcon(FontAwesomeIcons.camera),
                                          color: Theme.of(context).colorScheme.onBackground,
                                          style: ButtonStyle(
                                            backgroundColor: MaterialStateProperty.all(
                                              Theme.of(context).colorScheme.background.withAlpha(180),
                                            ),
                                            shape: MaterialStateProperty.all(
                                              const CircleBorder(),
                                            ),
                                            padding: MaterialStateProperty.all(
                                              const EdgeInsets.all(10),
                                            ),
                                          ),
                                          onPressed: () async {
                                            final url = await StorageService.instance.upload(
                                              context: context,
                                              file: false,
                                              progress: (p) => progressEvent.add(p),
                                              complete: () => progressEvent.add(null),
                                            );
                                            my?.update(stateImageUrl: url);
                                          },
                                        )
                                      : const SizedBox.shrink(),
                                ),
                              ),
                            ],
                          ),
                          // THis colum is for the loading for upload
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const SizedBox(
                                height: 220,
                                // this is added to make is as wide as it can.
                                width: double.maxFinite,
                              ),
                              StreamBuilder(
                                  stream: progressEvent.stream,
                                  builder: (context, snapshot) => snapshot.data == null
                                      ? const SizedBox()
                                      : LinearProgressIndicator(value: snapshot.data ?? 0)),
                            ],
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              // This is the spacing above
                              const SizedBox(
                                // backgroundHeight[220] - offset[70]
                                height: 150,
                                // this is added to make is as wide as it can.
                                width: double.maxFinite,
                              ),

                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: md),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: sm),
                                      child: UserProfileAvatar(
                                        key: ValueKey(user.photoUrl),
                                        user: user,
                                        radius: sm,
                                        size: 90,
                                        backgroundColor: Theme.of(context).colorScheme.background,
                                        borderColor: Theme.of(context).colorScheme.background,
                                        borderWidth: 3,
                                        // size: xxxl,
                                        delete: false,
                                        upload: editMode,
                                        progressBuilder: (progress) => CircularProgressIndicator(
                                          valueColor: AlwaysStoppedAnimation(Theme.of(context).colorScheme.primary),
                                          value: progress,
                                        ),
                                      ),
                                    ),
                                    spaceSm,
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const SizedBox(height: 70 / 2 + 5),
                                          spaceLg,
                                          spaceXs,
                                          Text(
                                            user.name,
                                            style: Theme.of(context).textTheme.titleMedium!.copyWith(
                                                  fontWeight: FontWeight.bold,
                                                  height: 1.0,
                                                ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          spaceXxs,
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              Text(
                                                (UserType.name[user.type] ?? ''),
                                                style: Theme.of(context).textTheme.labelMedium,
                                              ),
                                              spaceXxs,
                                              Text(
                                                user.age != 0 && user.birthYear != 0 && user.gender.isNotEmpty
                                                    ? '${user.age}/${user.gender} '
                                                    : '',
                                                style: Theme.of(context).textTheme.labelMedium,
                                              ),
                                              spaceXxs,
                                              // Add FOllowings
                                              Text(
                                                'Followings (${user.followings.length})'
                                                    .tr(ko: '팔로잉 (${user.followings.length})'),
                                                style: Theme.of(context).textTheme.labelMedium,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      spaceXl
                    ],
                  ),
                ),
                if (!user.isComplete)
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: xs, horizontal: sm),
                    padding: const EdgeInsets.all(md),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.tertiaryContainer,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          RichText(
                            text: TextSpan(
                              style: Theme.of(context).textTheme.titleMedium,
                              children: [
                                const TextSpan(text: 'Complete your profile '),
                                WidgetSpan(
                                  child: FaIcon(
                                    FontAwesomeIcons.solidSealExclamation,
                                    color: Theme.of(context).colorScheme.onTertiaryContainer,
                                    size: 20,
                                  ),
                                ),
                              ],
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            'Update your profile so that you can use all the features.'
                                .tr(ko: '프로필을 업데이트하여 모든 기능을 사용할 수 있습니다.'),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                Container(
                  margin: const EdgeInsets.symmetric(vertical: xs, horizontal: sm),
                  padding: const EdgeInsets.symmetric(vertical: sm, horizontal: xs),
                  decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.secondary.withAlpha(20),
                      borderRadius: BorderRadius.circular(20)),
                  child: Column(
                    children: [
                      _userDetailInkWell(
                        label: 'Name'.tr(ko: '이름'),
                        userDetail: user.name,
                        onTapOnEditMode: () =>
                            context.push(RequiredProfileNameScreen.routeName, extra: {'thisScreenOnly': true}),
                      ),
                      _userDetailInkWell(
                        label: 'Age/Gender'.tr(ko: '나이/성별'),
                        // Will be reviewed
                        userDetail: user.age == null || user.gender.isEmpty ? '' : '${user.age}/${user.gender}',
                        onTapOnEditMode: () => context.push(ProfileUpdateBirthdayGender.routeName),
                      ),
                      _userDetailInkWell(
                        label: 'User Type'.tr(ko: '유저 타입'),
                        userDetail: UserType.name[user.type] ?? '',
                        onTapOnEditMode: () => context.push(
                          RequiredProfileTypeScreen.routeName,
                          extra: {'thisScreenOnly': true},
                        ),
                      ),
                      _userDetailInkWell(
                        label: 'Sport'.tr(ko: '스포츠'),
                        userDetail: Sport.displayName[athlete.sport] ?? '',
                        onTapOnEditMode: () => context.push(
                          RequiredProfileSportScreen.routeName,
                          extra: {'thisScreenOnly': true},
                        ),
                      ),
                      if (athlete.user.type == UserType.coach) ...[
                        _userDetailInkWell(
                          // Will be reviewed
                          label: 'Coach Position'.tr(ko: '코치 포지션'),
                          userDetail: athlete.coachPosition ?? '',
                          onTapOnEditMode: () => context.push(RequiredProfileCoachDetailsPositionScreen.routeName),
                        ),
                        _userDetailInkWell(
                          label: 'League'.tr(ko: '리그'),
                          userDetail: athlete.league ?? '',
                          onTapOnEditMode: () => context.push(RequiredProfileCoachDetailsLeagueScreen.routeName),
                        ),
                        _userDetailInkWell(
                          label: 'School'.tr(ko: '학교'),
                          userDetail: athlete.school ?? '',
                          onTapOnEditMode: () => context.push(RequiredProfileCoachDetailsSchoolScreen.routeName),
                        ),
                      ],
                      // Don't use else here because there are some chance
                      // That the user haven't set the user type yet
                      if (athlete.user.type == UserType.player) ...[
                        _userDetailInkWell(
                          label: 'Position'.tr(ko: '포지션'),
                          userDetail: athlete.positionsToString,
                          onTapOnEditMode: () => context.push(ProfileUpdatePositionScreen.routeName),
                        ),
                        _userDetailInkWell(
                          label: 'School Level - Grade'.tr(ko: '학교 수준 - 학년'),
                          userDetail: [athlete.schoolLevel, athlete.schoolGrade].contains(null)
                              ? ''
                              : athlete.schoolLevelInfo ?? '',
                          onTapOnEditMode: () => context.push(
                            RequiredProfilePlayerDetailsSchoolGradeLevelScreen.routeName,
                            extra: {'thisScreenOnly': true},
                          ),
                        ),
                        _userDetailInkWell(
                          label: 'GPA'.tr(ko: '학점'),
                          userDetail: athlete.gpa != null ? athlete.gpa.toString().trim() : '',
                          onTapOnEditMode: () => context.push(
                            RequiredProfilePlayerDetailsGpaScreen.routeName,
                            extra: {'thisScreenOnly': true},
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                spaceLg,
              ],
            );
          },
        ),
      ),
    );
  }

  // Will be updated by dev2
  // Still ongoing
  InkWell _userDetailInkWell(
      {required String label, required String userDetail, required Function()? onTapOnEditMode}) {
    return InkWell(
      key: Key('Profile_$label'),
      // overlayColor: MaterialStateColor.resolveWith((states) => Colors.red),
      onTap: editMode || userDetail.isEmpty ? () => onTapOnEditMode?.call() : null,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: sm, vertical: xs),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: Theme.of(context).textTheme.labelSmall!.copyWith(fontWeight: FontWeight.w300),
                  ),
                  spaceXxs,
                  if (userDetail.isEmpty) ...[
                    RichText(
                      text: TextSpan(
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                        children: [
                          TextSpan(text: 'Set up $label '.tr(ko: '$label 설정')),
                          WidgetSpan(
                            child: FaIcon(
                              FontAwesomeIcons.solidSealExclamation,
                              color: Theme.of(context).colorScheme.primary,
                              size: 20,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.start,
                    ),
                  ] else ...[
                    Text(
                      toBeginningOfSentenceCase(userDetail) ?? '',
                      maxLines: 1,
                      style: Theme.of(context).textTheme.titleLarge,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            if (editMode == true) ...[
              spaceSm,
              const FaIcon(FontAwesomeIcons.solidPen, size: sm),
            ],
          ],
        ),
      ),
    );
  }
}
