import 'package:grc/services/translation.service.dart';

class Gender {
  static const m = "M";
  static const f = "F";

  static const values = [m, f];

  static final Map<String, String> name = {
    m: 'Male'.tr(ko: '남성'),
    f: 'Female'.tr(ko: '여성'),
    'both': 'Both'.tr(ko: '모두')
  };
}
