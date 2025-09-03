# GRC

GRC Project

- [GRC](#grc)
  - [Flowchart](#flowchart)
    - [Profile completion check](#profile-completion-check)
  - [User](#user)
    - [User profile complete](#user-profile-complete)
    - [User name](#user-name)
  - [Developer](#developer)
    - [How to use translation](#how-to-use-translation)
  - [User search](#user-search)
  - [GoRouter](#gorouter)
  - [TEST](#test)
    - [Integtration test](#integtration-test)
    - [Hot Restart](#hot-restart)
    - [Screenshots](#screenshots)
  - [defult mode (ThemeMode.system)](#defult-mode-thememodesystem)
  - [dark mode](#dark-mode)

## Flowchart

### Profile completion check

- On user login, or app boot(start), check profile compelte. See [User profile complete](#user-profile-complete) chapter.

```mermaid
flowchart TD
Entry--Login-->homeInit[initState** in Home Screen]
appStart[App restart with login]-->homeInit
homeInit-->checkProfile{Is profile complete?\ncheckProfile**}
checkProfile--No-->profileComplete[/Profile Completion Dialog /]
checkProfile--Yes-->Home
profileComplete-->name[Input Name Screen]-->profileComplete
profileComplete-->photo[Upload Profile Photo Screen]-->profileComplete
profileComplete-->userType{Choose Coach or Player}
userType--Coach-->coachProfile[Coach Profile Screen]
userType--Player-->playerProfile[Player Profile Screen]
coachProfile-->profileComplete
playerProfile-->profileComplete
profileComplete-->Home
```

## User

### User profile complete

The login user must complete his profile before he gets permission to use the app. The condition of the completion is the following;

- name(first name, last name, middle name)
- profile photo
- player profile
- coach profile

### User name

- `displayName` is the display name to be displayed on the screen.
- `name` is the full name.
  - `name` is a combination of `lastname m. firstname`.
  - For player, there will only one input box for `name`.
  - For coach, there will be three input box. for `first name`, `last name`, `middle name`.

## Developer

### How to use translation

```dart
Text(TranslationService.instance.tr('appName')),
const SizedBox(height: 20),
Text("${TranslationService.instance.tr('welcome')} ${user.name}"),
const SizedBox(height: 20),
Text(TranslationService.instance.tr('appName')),
Text(TranslationService.instance.tr('home')),
Text(TranslationService.instance.tr('Wrong spelling')),
Text('appName'.tr),
Text('No code'.tr),
Text('version'.tr),
Text('homeTitle'.tr),
Text("Hello, ${user.displayName}! (uid: ${user.uid})"),
```

## User search

- For coach search, simple input the text on search box. Then, it will search first name, last name, full name, city, school.
- For student earch,

## GoRouter

```dart
GoRouter.of(context).go('/home');
```

Shortcut

```dart
context.go('/home');
```

## TEST

### Integtration test

Install patrol cli

```sh
dart pub global activate patrol_cli

```
### Hot Restart 

To Develop the test using patrol test, run Below;

defualt mode is using the ThemeMode.system

```sh
patrol develop --target integration_test/main_patrol_test.dart -d "iPhone 15 Pro Max"

```
dark mode 
```sh
patrol develop --target integration_test/main_patrol_dark_test.dart -d "iPhone 15 Pro Max"
```


### Screenshots 
Taking screenshot on diffirent devices;

## defult mode (ThemeMode.system)
Iphone 15 Pro Max
```sh
flutter drive --driver test_driver/ios_pro_max_screenshot.dart --target integration_test/main_screenshot_test.dart -d "iPhone 15 Pro Max"
```

Iphone SE (3rd Generation)

```sh
flutter drive --driver test_driver/ios_se_screenshot.dart --target integration_test/main_screenshot_test.dart -d "Iphone SE (3rd generation)"
```

Andriod

andriod currently does'nt support mulitple screenshot it can only make screenshot one test at a time.

flutter issue `https://github.com/flutter/flutter/issues/92381`

```sh
flutter drive --driver test_driver/andriod_screenshot.dart --target integration_test/main_screenshot_test.dart -d "emulator-5554"
```

## dark mode 

```sh 
flutter drive --driver test_driver/iphone_pro_max_screenshot_dark.dart --target integration_test/main_screenshot_dark_test.dart -d "iPhone 15 Pro Max"
```

```sh 
flutter drive --driver test_driver/iphone_se_screenshot_dark.dart --target integration_test/main_screenshot_dark_test.dart -d "iPhone SE (3rd generation)"
```