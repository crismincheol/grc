import 'package:grc/services/translation.service.dart';

class Sport {
  /// Sport category
  static const String basketball = 'basketball';
  static const String baseball = 'baseball';
  static const String soccer = 'soccer';

  /// Sport positions
  /// Baseball: pitcher, catcher, infielder, outfielder
  static const String pitcher = 'pitcher';
  static const String catcher = 'catcher';
  static const String infielder = 'infielder';
  static const String outfielder = 'outfielder';

  /// Basketball: guard, forward, center
  static const String guard = 'guard';
  static const String forward = 'forward';
  static const String center = 'center';

  /// Soccer: defensive, midfield, attacking, goalkeeper
  static const String defensive = 'defensive';
  static const String midfield = 'midfield';
  static const String attacking = 'attacking';
  static const String goalkeeper = 'goalkeeper';

  /// Pitcher Handedness
  static const String lhp = 'lhp';
  static const String rhp = 'rhp';

  /// Coach Positions
  static const String head = 'head';
  static const String assistance = 'assistance';

  /// Translatable Sport positions
  // This was added so that we can use both English and Korean translations
  static Map<String, String> get positionName => {
        pitcher: 'Pitcher'.tr(ko: '투수'),
        catcher: 'Catcher'.tr(ko: '캐쳐'),
        infielder: 'Infielder'.tr(ko: '내야수'),
        outfielder: 'Outfielder'.tr(ko: '외야수'),
        guard: 'Guard'.tr(ko: '가드'),
        forward: 'Forward'.tr(ko: '포워드'),
        center: 'Center'.tr(ko: '센터'),
        defensive: 'Defensive'.tr(ko: '수비수'),
        midfield: 'Midfield'.tr(ko: '미드필더'),
        attacking: 'Attacking'.tr(ko: '공격수'),
        goalkeeper: 'Goalkeeper'.tr(ko: '골키퍼'),
      };

  /// Sport names
  static const List<String> values = [basketball, baseball, soccer];

  /// The text that should be displayed to the user
  static Map<String, String> get displayName => {
        basketball: 'Basketball'.tr(ko: '농구'),
        baseball: 'Baseball'.tr(ko: '야구'),
        soccer: 'Soccer'.tr(ko: '축구'),
      };

  /// Sport positions
  static Map<String, List<String>> get playerPositions => {
        baseball: [pitcher, catcher, infielder, outfielder],
        basketball: [guard, forward, center],
        soccer: [defensive, midfield, attacking, goalkeeper],
      };

  static const pitcherHandedness = [lhp, rhp];

  /// Sport hashtags
  static const baseballHashtags = [
    'pitcher',
    'catcher',
    'shortstop',
    'outfield',
    'firstbase',
    'secondbase',
    'thirdbase',
    '90mph',
    '140km/h',
    '135km/h',
    'd1',
    'd2',
    'd3',
    'jucoBullpen',
    'bp',
    'fungo',
    'training'
  ];
  static const basketballHashtags = ['guard', 'forward', 'center', 'running', 'training'];
  static const soccerHashtags = ['defensive', 'midfield', 'attacking', 'goalKeeper', 'running', 'training'];

  static Set<String> get allHashtags => <String>{...baseballHashtags, ...basketballHashtags, ...soccerHashtags};

  static const hashtag = {
    Sport.baseball: baseballHashtags,
    Sport.basketball: basketballHashtags,
    Sport.soccer: soccerHashtags,
  };

  static const coachPosition = [head, assistance];

  static Map<String, String> get coachPositionName => {
        Sport.head: 'Head Coach'.tr(ko: '헤드 코치'),
        Sport.assistance: 'Assistance Coach'.tr(ko: '어시스턴트 코치'),
        '': '',
      };

  @Deprecated('Use League.values instead')
  static const league = ['d1', 'd2', 'd3', 'naia', 'junior', 'college'];

  Sport._();
}
