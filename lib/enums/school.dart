import 'package:grc/services/translation.service.dart';

class School {
  static const String middle = 'middle';
  static const String high = 'high';
  static const String college = 'college';

  /// map() exists in Iterable. so, whatever iterable, you can use map()
  /// List.map( ( e ) => ... )
  ///
  /// List abc = Map.entries().map( ( e ) => e.key + e.value  )
  ///
  static final Map<String, ({String name, String displayName, List<int> grades})> level = {
    middle: (
      name: 'Middle'.tr(ko: '중학교'),
      displayName: 'Middle School'.tr(ko: '중학교'),
      grades: [1, 2, 3],
    ),
    high: (
      name: 'High'.tr(ko: '고등학교'),
      displayName: 'High School'.tr(ko: '고등학교'),
      grades: [1, 2, 3],
    ),
    college: (
      name: 'College'.tr(ko: '대학'),
      displayName: 'College'.tr(ko: '대학'),
      grades: [1, 2, 3, 4],
    ),
  };

  // nth grade
  static final Map<int, String> grade = {
    1: '1st'.tr(ko: '1학년'),
    2: '2nd'.tr(ko: '2학년'),
    3: '3rd'.tr(ko: '3학년'),
    4: '4th'.tr(ko: '4학년'),
  };

  School._();
}
