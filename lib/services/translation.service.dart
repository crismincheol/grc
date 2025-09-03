import 'package:grc/services/app.service.dart';

/// Texts for translations
///
/// Hot restart is required after changing this file.
Map<String, Map<String, String>> _texts = {
  'appName': {'en': 'GRC App', 'ko': 'GRC 앱', "ja": "GRCアプリ"},
  'version': {'en': 'Version', 'ko': '버전'},
  'homeTitle': {'en': 'GRC Home', 'ko': 'GRC 홈'},
  'welcome': {'en': 'Welcome', 'ko': '환영'},
  "profile-updated": {"en": "Profile updated", "ko": "프로필이 업데이트되었습니다."},
  "profile-updated-message": {"en": "Your profile has been updated.", "ko": "프로필이 업데이트되었습니다."},
};

/// Translate extension
///
///
/// If there is no translation for the current language in the parameters and the [_texts],
/// it will return the code.
///
///
/// For instance, the text is like blow;
///
/// _texts = {
///   'appName': {'en': 'GRC App', 'ko': 'GRC 앱', "ja": "GRCアプリ"},
/// }
///
///
/// - 'abc'.tr() // returns 'abc' since there is no 'abc' in the _texts variable and no parameters.
/// - 'appName'.tr() // returns 'GRC App'
/// - 'appName'.tr(ko: '앱 이름', ja: 'アプリ名') // returns '앱 이름' if the device is set to Korean
/// - 'appName'.tr(ko: '앱 이름', ja: 'アプリ名') // returns 'アプリ名' if the device is set to Japanese
/// - 'appName'.tr(ko: '앱 이름', ja: 'アプリ名') // returns 'GRC App' if the device is set to English
/// - 'appName'.tr(ko: '앱 이름', ja: 'アプリ名') // returns 'appName' if the device is set to Chinese
///     since the Chinese is missing on the _text variable, it will return the code.
///
/// Usage:
/// - 'appName'.tr()
/// - 'appName'.tr(ko: '앱 이름', ja: 'アプリ名')
/// - appName.tr() // where the ```appName``` is a variable of String type, or it can be a constant.
/// - appName // where the ```appName``` is a getter that will translate.
///
///
extension TranslationExtension on String {
  String tr({String? ko, String? ja, String? ch}) {
    final lang = AppService.instance.languageCode;
    if (lang == 'ko') return ko ?? this;
    if (lang == 'ja') return ja ?? this;
    if (lang == 'ch') return ch ?? this;

    return _texts[this]?[lang] ?? this;
  }
}

/// To make it shorter, you can use the getter.
String get appName => 'Athletian'.tr(ko: 'Athletian');
