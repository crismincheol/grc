import 'package:grc/services/translation.service.dart';

class League {
  static const String d1 = 'd1';
  static const String d2 = 'd2';
  static const String d3 = 'd3';
  static const String naia = 'naia';
  static const String junior = 'junior';
  static const String college = 'college';

  static const List<String> values = [d1, d2, d3, naia, junior, college];

  static final Map<String, String> displayName = {
    d1: 'D1'.tr(ko: '1부'),
    d2: 'D2'.tr(ko: '2부'),
    d3: 'D3'.tr(ko: '3부'),
    naia: 'NAIA'.tr(ko: 'NAIA'),
    junior: 'Junior'.tr(ko: '주니어 칼리지'),
    college: 'College'.tr(ko: '대학'),
  };

  League._();
}
