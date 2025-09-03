import 'package:grc/services/translation.service.dart';

class UserType {
  static const coach = 'coach';
  static const player = 'player';

  static const values = [coach, player];

  // The name to show in the UI
  static Map<String, String> get name => {
        coach: 'Coach'.tr(ko: '코치'),
        player: 'Player'.tr(ko: '선수'),
      };
}
