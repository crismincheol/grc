import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:grc/enums/school.dart';
import 'package:grc/enums/user_type.enum.dart';
import 'package:grc/services/translation.service.dart';
import 'package:intl/intl.dart' as intl;
import 'package:fireflutter/fireflutter.dart';
import 'package:grc/enums/sport.dart';

class Athlete {
  final User user;
  final bool firstLogin;

  final String? sport;

  // Player Details
  final List<String> positions;
  final String? pitcherHandedness;
  final String? gpa;
  final String? schoolLevel;
  final int? schoolGrade;

  static const String pitcher = 'pitcher';

  // Coach Details
  final String? coachPosition;
  final String? school;
  final String? city;
  final String? province;
  final String? country;
  final String? league;

  static const List<String> fields = [
    'sport',
    'positions',
    'pitcherHandedness',
    'type',
    'name',
    'firstName',
    'lastName',
    'middleName',
    'gender',
    'coachPosition',
    'league',
    'schoolLevel',
    'schoolGrade',
  ];

  Athlete({
    required this.user,
    // Baseball, Basketball, Soccer.
    required this.sport,
    // if the user is logging in for the first time
    this.firstLogin = true,
    // Positions of the player (Multiple, depending on the sport)
    required this.positions,
    // Left-handed or Right-handed Pitcher
    required this.pitcherHandedness,
    required this.gpa,
    // School Level (high, middle, college)
    required this.schoolLevel,
    // Grade Level (high 1-3, middle 1-3, college 1-4)
    required this.schoolGrade,
    // Coach's position (Head or Assistance)
    required this.coachPosition,
    required this.school,
    // City, Province, Country of the school
    required this.city,
    required this.province,
    required this.country,
    required this.league,
  });

  factory Athlete.fromUser(User user) {
    return Athlete(
      user: user,
      sport: user.data['sport'],
      firstLogin: user.data['firstLogin'] ?? true,
      positions: List<String>.from(user.data['positions'] ?? []),
      pitcherHandedness: user.data['pitcherHandedness'],
      gpa: user.data['gpa'],
      schoolLevel: user.data['schoolLevel'],
      schoolGrade: user.data['schoolGrade'],
      coachPosition: user.data['coachPosition'],
      school: user.data['school'],
      city: user.data['city'],
      province: user.data['province'],
      country: user.data['country'],
      league: user.data['league'],
    );
  }

  // Both Coach and Player Methods

  /// Check if the user has birthYear
  bool get hasBirthYear => user.birthYear != 0;

  /// Check if the user completed the profile
  /// github https://github.com/users/thruthesky/projects/9/views/29?pane=issue&itemId=41057470
  bool get isCompleteProfile {
    if (user.type == UserType.coach) {
      return hasBirthYear && hasSport && hasSchool && hasCity;
    }
    if (user.type == UserType.player) {
      return hasBirthYear && hasSport && hasPosition && hasSchoolLevel;
    }
    return false;
  }

  bool get isNotCompleteProfile => !isCompleteProfile;

  /// Returns true if the user has enough followings
  /// Adjust the number to adjust how many followings is enough.
  bool get hasEnoughFollowings => user.followings.length >= 3;

  /// Returns school name of the school level
  String? get schoolLevelName {
    return School.level[schoolLevel!]?.name;
  }

  /// Returns school level and grade as a string.
  String? get schoolLevelInfo {
    if (schoolLevel == null) return null;
    final name = School.level[schoolLevel!]!.name;
    final grade = schoolGrade == null ? '' : ' - $schoolGrade';
    return '$name$grade';
  }

  /// Returns school level index
  int get schoolLevelIndex => School.level.keys.toList().indexOf(schoolLevel!);

  /// Returns the grades of the school level that the user is in.
  List<String> get schoolLevelGrades => School.level[schoolLevel!]!.grades.map((e) => 'Grade $e').toList();

  /// Find what is missing in the profile
  String? get checkMissingProfile {
    if (!hasBirthYear) return 'birthYear';
    if (!hasSport) return 'sport';
    if (user.type == UserType.coach) {
      if (!hasSchool) return 'school';
      if (!hasCity) return 'city';
    }
    if (user.type == UserType.player) {
      if (!hasPosition) return 'position';
      if (!hasSchoolLevel) return 'schoolLevel';
    }
    return null;
  }

  /// returns true if the user is a player, otherwise false
  bool get isPlayer => user.type == UserType.player;

  /// returns true if the user is a coach, otherwise false
  bool get isCoach => user.type == UserType.coach;

  /// Returns the message of the missing profile detail
  static String missingProfileDetailMessage(String? missing) {
    if (missing == 'birthYear') {
      return 'Please fill out your birth year.'.tr(ko: '태어난 해를 입력해 주세요.');
    }
    if (missing == 'sport') {
      return 'Please select your sport.'.tr(ko: '스포츠를 선택해 주세요.');
    }
    if (missing == 'school') {
      return 'Please fill out your school.'.tr(ko: '학교를 입력해 주세요.');
    }
    if (missing == 'city') {
      return 'Please fill out your city.'.tr(ko: '도시를 입력해 주세요.');
    }
    if (missing == 'position') {
      return 'Please select your position.'.tr(ko: '포지션을 선택해 주세요.');
    }
    if (missing == 'schoolLevel') {
      return 'Please select your school level.'.tr(ko: '학교 레벨을 선택해 주세요.');
    }
    return 'No missing profile detail.'.tr(ko: '프로필을 모두 입력하셨습니다.');
  }

  // Coach Methods

  /// Check if the coach has a position
  bool get hasCoachPosition => coachPosition != null && coachPosition != '';

  /// Check if the coach has a school
  bool get hasSchool => school != null && school != '';

  /// Check if the coach has a city
  bool get hasCity => city != null && city != '';

  // Player Methods

  /// Set the sport of the player
  Future setSport(String sport) async {
    if (!Sport.values.contains(sport)) {
      toast(title: 'Error!', message: 'Invalid sport value: $sport');
      return;
    }
    await my!.update(extra: {'sport': sport, 'positions': [], 'pitcherHandedness': ''});
  }

  Future setPosition(String position) async {
    positions.contains(position)
        ? await user.update(extra: {
            'positions': FieldValue.arrayRemove([position]),
            if ([...positions, position].contains('pitcher') == false) 'pitcherHandedness': '',
          })
        : await user.update(
            extra: {
              'positions': FieldValue.arrayUnion([position]),
              if ([
                    ...positions.toSet().difference({position}).toList()
                  ].contains('pitcher') ==
                  false)
                'pitcherHandedness': '',
            },
          );
  }

  /// Set the pitcher handedness of the player
  /// lhp: left-handed pitcher
  /// rhp: right-handed pitcher
  Future setPitcherHandedness(String handedness) async {
    await user.update(extra: {'pitcherHandedness': handedness});
  }

  /// Check if the player has a school level
  bool get hasSchoolLevel => schoolLevel != null && schoolLevel != '';

  /// Check if the player has a sport
  bool get hasSport => sport != null && sport != '';

  /// Check if the player is a pitcher
  bool get isPitcher => positions.contains(pitcher);

  /// Check if the player has a position
  bool get hasPosition {
    if (positions.isEmpty) return false;
    if (isPitcher == false) return true;
    if (pitcherHandedness == null || pitcherHandedness == '') return false;
    return true;
  }

  String get positionsToString {
    if (positions.isEmpty) return '';
    final casedPositions =
        positions.map((position) => intl.toBeginningOfSentenceCase(Sport.positionName[position])).toList();
    return casedPositions.join(', ').replaceAll(
          'Pitcher'.tr(ko: '투수'),
          pitcherHandedness == 'lhp' ? 'Left-Hand Pitcher'.tr(ko: "왼손 투수") : 'Right-Hand Pitcher'.tr(ko: "오른손 투수"),
        );
  }

  List<String> get positionsToStringList {
    if (positions.isEmpty) return [];

    final casedPositions =
        positions.map((position) => intl.toBeginningOfSentenceCase(Sport.positionName[position])!).toList();
    return casedPositions
        .map(
          (e) => e.replaceAll(
            'Pitcher'.tr(ko: '투수'),
            pitcherHandedness == 'lhp' ? 'Left-Hand Pitcher'.tr(ko: "왼손 투수") : 'Right-Hand Pitcher'.tr(ko: "오른손 투수"),
          ),
        )
        .toList();
  }

  /// Get the index of the pitcher handedness
  int get pitcherHandIndex {
    if (pitcherHandedness == 'lhp') return 0;
    if (pitcherHandedness == 'rhp') return 1;
    return -1;
  }

  Map<String, dynamic> toMap() {
    return {
      'sport': sport,
      'positions': positions,
      'pitcherHandedness': pitcherHandedness,
      'gpa': gpa,
      'schoolLevel': schoolLevel,
      'schoolGrade': schoolGrade,
      'coachPosition': coachPosition,
      'school': school,
      'city': city,
      'province': province,
      'country': country,
      'league': league,
      ...user.toMap(),
    };
  }

  @override
  String toString() {
    return 'GrcUser{user: $user, sport: $sport, positions: $positions, pitcherHandedness: $pitcherHandedness, gpa: $gpa, schoolLevel: $schoolLevel, schoolGrade: $schoolGrade coachPosition: $coachPosition, school: $school, city: $city, province: $province, country: $country, league: $league}';
  }

  bool get checkComplete {
    if (user.type == UserType.player) {
      if (hasSport == false) return false;
      if (sport == null) return false;
      if (positions.isEmpty) return false;
      if (positions.contains('pitcher') && pitcherHandIndex == -1) return false;
      if (schoolGrade == null) return false;
      if (schoolLevel == null) return false;
    }
    if (user.type == UserType.coach) {
      if (hasSport == false) return false;
      if (sport == null) return false;
      if (coachPosition == null || coachPosition!.isEmpty) return false;
      if (school == null || school!.isEmpty) return false;
      if (city == null || city!.isEmpty) return false;
      if (league == null || league!.isEmpty) return false;
    }
    return true;
  }
}
