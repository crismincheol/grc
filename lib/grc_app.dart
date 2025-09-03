import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:devicelocale/devicelocale.dart';
import 'package:firebase_auth/firebase_auth.dart' as auth;
import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_ui_firestore/firebase_ui_firestore.dart';
import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';
import 'package:grc/router.dart';
import 'package:grc/screens/feed/feed.edit.screen.dart';
import 'package:grc/screens/feed/widgets/feed.list.post_card.dart';
import 'package:grc/screens/feed/widgets/grc.comment.one_line.list_tile.dart';
import 'package:grc/services/app.service.dart';
import 'package:grc/services/supabase.service.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/grc.chat.room.message_box.dart';
import 'package:grc/widgets/grc.public_profile.screen.dart';
import 'package:grc/widgets/grc.appbar_title.dart';
import 'package:grc/widgets/grc_comment.edit.bottom_sheet.dart';
import 'package:grc/widgets/grc_custom_chat_appbar.dart';
import 'package:grc/widgets/grc_dialog.dart';
import 'package:grc/widgets/page_padding.dart';
import 'package:grc/widgets/share_button.dart';
import 'package:intl/intl.dart';
import 'package:shorebird_code_push/shorebird_code_push.dart';

class GrcApp extends StatefulWidget {
  const GrcApp({super.key, this.test = false, this.themeMode = ThemeMode.system});

  final bool test;
  // this is for testing only.
  final ThemeMode themeMode;

  @override
  State<GrcApp> createState() => _GrcAppState();
}

class _GrcAppState extends State<GrcApp> {
  @override
  void initState() {
    super.initState();

    initTranslation();
    initFeedService();

    initDynamicLinks();

    initUserService();
    initChatService();
    initPostService();
    initCommentService();
    initReportService();

    initActivityService();

    if (widget.test) {
      // Do something on test
      // Or don't do someting
    } else {
      // Run this code only on production and development.
      initShareService();
      initMessagingService();
      initShorebirdCodePush();
      initSupabase();
    }

    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      FireFlutterService.instance.init(
        context: () => router.routerDelegate.navigatorKey.currentContext!,
        custom: FireFlutterCustomize(
          alert: ({
            required BuildContext context,
            required String title,
            required String message,
          }) =>
              showDialog(
            context: context,
            builder: (BuildContext context) => GrcDialog(
              backgroundColor: Theme.of(context).colorScheme.surface,
              title: title,
              message: message,
              actions: [
                TextButton(onPressed: () => Navigator.of(context).pop(), child: Text('Close'.tr(ko: '닫기'))),
              ],
            ),
          ),
          confirm: (
                  {required BuildContext context,
                  required String title,
                  required String message,
                  List<Widget>? actions}) =>
              showDialog<bool?>(
            context: context,
            builder: (BuildContext context) => GrcDialog(
              backgroundColor: Theme.of(context).colorScheme.surface,
              title: title,
              message: message,
              actions: actions,
            ),
          ),
          prompt: ({
            required BuildContext context,
            required String title,
            String? hintText,
            String? initialValue,
            String? subtitle,
          }) =>
              showDialog<String?>(
            context: context,
            builder: (BuildContext context) {
              final controller = TextEditingController(text: initialValue);
              return GrcDialog(
                backgroundColor: surface,
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: titleMedium,
                    ),
                    if (subtitle != null) ...[
                      Text(subtitle),
                      const SizedBox(height: sizeMd),
                    ],
                    TextField(
                      controller: controller,
                      decoration: InputDecoration(hintText: hintText),
                    ),
                  ],
                ),
                actions: <Widget>[
                  TextButton(
                    onPressed: () => Navigator.pop(context, controller.text),
                    child: Text(tr.ok),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(tr.cancel),
                  ),
                ],
              );
            },
          ),
        ),
      );

      AppService.instance.init(context: () => router.routerDelegate.navigatorKey.currentContext!);

      if (kDebugMode) {
        Timer(const Duration(microseconds: 500), () async {
          /// ----------- TEST ---------------
          /// Uncomment the following code to test the app or update the design.
          ///
          ///
          ///

          // router.routerDelegate.navigatorKey.currentContext!.push(UserActivityScreen.routeName);

          // /// Open chat room to user:
          // - pGYlyTaitTZ8C54UuDPAl5Y63103
          // - N3xRDwiv3qcr2GXVR3zDkMRBNU23 (admin)
          // - y4E5Nyi6MTNe25EP0q6kMVfePGa2
          // await User.get('N3xRDwiv3qcr2GXVR3zDkMRBNU23').then((u) =>
          //     ChatService.instance.showChatRoom(context: router.routerDelegate.navigatorKey.currentContext!, user: u));

          // router.routerDelegate.navigatorKey.currentContext!.go(MenuScreen.routeName);
          // router.routerDelegate.navigatorKey.currentContext!.go(SearchScreen.routeName);

          // Show display admin file list screen.
          // Navigator.of(context).push(MaterialPageRoute(builder: (c) => const AdminFileListScreen()));

          // Show display user screen

          // UserService.instance.userChanges.listen((user) async {
          //   debugPrint("---> userChanges: $user");
          // });

          // UserService.instance.showPublicProfileScreen(context: context, uid: 'MXdHtIZjVMYprpLi74RUTEgCWmM2');

          // UserService.instance.customize.showPublicProfileScreen!
          //     .call(router.routerDelegate.navigatorKey.currentContext!, uid: 'MXdHtIZjVMYprpLi74RUTEgCWmM2');

          // context.push(MenuScreen.routeName);
          // context.push(NewPorifleScreen.routeName);
          // context.push(AdminUserSearchScreen.routeName);

          // Open test screen
          // context.push(TestScreen.routeName);

          // Open the required - profile, name, user type etc.
          // To show the required profile update dialog, uncomment the following code.
          // showGeneralDiadog(
          //   context: context,
          //   pageBuilder: ($, $$, $$$) {
          //     return const RequiredProfileUpdateDiadog();
          //   },
          // );
          // Show user type screen
          // AppState.of.showUserTypeScren();

          // showGeneralDiadog(
          //   context: context,
          //   pageBuilder: ($, $$, $$$) {
          //     return const RequiredProfileUpdateDiadog();
          //   },
          // );

          // GoRouter.of(context).push(MyViewersScreen.routeName);
          // Show user name screen
          // AppState.of.showUserNameScreen();

          // Show user photo screen
          // AppState.of.showUserPhotoScreen();

          // Show player deatils screen
          // AppState.of.showPlayerDetailsScreen();

          // Navigator.of(context).push(
          //   MaterialPageRoute(
          //     builder: (c) => const AdminBackfillScreen(),
          //   ),
          // );

          // Navigator.of(context).push(
          //   MaterialPageRoute(builder: (c) => const AdminUserListScreen()),
          // );

          // activityLog(type: 'mall', action: 'click', postId: randomString());
          // activityLog(type: 'mall', action: 'click', postId: randomString());
          // activityLog(type: 'mall', action: 'click', postId: randomString());
          // activityLog(type: 'mall', action: 'click', postId: randomString());
          // activityLog(type: 'mall', action: 'click', postId: randomString());
        });
      }
    });
  }

  initSupabase() async {
    SupabaseService.instance.init();
  }

  initNotificationChannel() async {
    if (MessagingService.instance.initialized == false) return;

    const MethodChannel channel = MethodChannel('com.grc.ath/push_notification');
    Map<String, String> channelMap1 = {
      "id": "DEFAULT_CHANNEL",
      "name": "Default push notifications",
      "description": "Default push notifications channel settings",
    };

    try {
      await channel.invokeMethod('createNotificationChannel', channelMap1);
      // dog('Finished creating channel1');
      // dog(res1.toString());
    } on PlatformException catch (e) {
      dog('Error while creating channel"');
      dog(e.toString());
    }
  }

  /// Init shorebird on release mode only.
  ///
  /// If it slows the app, then run it in the isolated process.
  ///
  Timer? timer;
  initShorebirdCodePush() async {
    if (!kReleaseMode) return;
    try {
      // Create an instance of the ShorebirdCodePush class
      final shorebirdCodePush = ShorebirdCodePush();

      // Get the current patch version, or null if no patch is installed.
      // final currentPatchversion = await shorebirdCodePush.currentPatchNumber();
      // toast(title: 'Current patch number', message: 'no; $currentPatchversion');

      timer = Timer.periodic(const Duration(minutes: 5), (_) async {
        // Check whether a patch is available to install.
        final isUpdateAvailable = await shorebirdCodePush.isNewPatchAvailableForDownload();

        if (isUpdateAvailable) {
          timer?.cancel();
          // toast(title: 'Downloading new version', message: 'Please wait while it downloads.');

          // Download a new patch.
          await shorebirdCodePush.downloadUpdateIfAvailable();
          toast(
              title: 'New version',
              message: 'New update is available. Please restart the app.',
              duration: const Duration(seconds: 30));
        }
      });
    } catch (e) {
      dog('------- >$e');
    }
  }

  final seedColor = Colors.deepPurple;
  get lightColorScheme => ColorScheme.fromSeed(seedColor: seedColor);
  get darkColorScheme => ColorScheme.fromSeed(seedColor: seedColor, brightness: Brightness.dark);

  @override
  Widget build(BuildContext context) {
//
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'GRC',
      themeMode: widget.themeMode,
      theme: _generateThemeData(lightColorScheme),
      darkTheme: _generateThemeData(darkColorScheme),
      routerConfig: router,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      // locale: const Locale('en', 'US'),
      supportedLocales: const [Locale('en', 'US'), Locale('ko', 'KR')],
    );
  }

  ThemeData _generateThemeData(ColorScheme colorScheme) {
    // Theme.of(context).textTheme.bodyLarge uses this context not the context of the ThemeData.
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      appBarTheme: AppBarTheme(
        surfaceTintColor: Colors.transparent,
        titleTextStyle: titleStyle.copyWith(color: colorScheme.onBackground),
        // GoogleFonts.lato(
        //   color: colorScheme.onBackground,
        //   fontSize: fsXl,
        //   fontWeight: FontWeight.w300,
        //   letterSpacing: 0.15,
        // ),
      ),

      textTheme: TextTheme(
        bodySmall: Theme.of(context).textTheme.bodyLarge!.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              letterSpacing: 0.1,
              // We need to set the color because the
              // Theme.of(context).textTheme uses the wrong colorScheme
              // So when we use the [Theme.of(context).textTheme] here, we
              // must set the color using [colorScheme]
              color: colorScheme.onBackground,
            ),
        bodyLarge: Theme.of(context).textTheme.bodyLarge!.copyWith(
              fontSize: fsLg,
              fontWeight: FontWeight.w400,
              // The original color uses colorScheme.primary
              // I think by default it should be onBackground
              // since it is a "body" text.
              color: colorScheme.onBackground,
            ),
        labelLarge: Theme.of(context).textTheme.labelLarge!.copyWith(
              color: colorScheme.primary,
            ),
        labelSmall: Theme.of(context).textTheme.labelSmall!.copyWith(
              color: colorScheme.primary,
              fontWeight: FontWeight.w300,
              letterSpacing: .7,
            ),
        labelMedium: Theme.of(context).textTheme.labelSmall!.copyWith(
              fontSize: fsSm,
              fontWeight: FontWeight.w300,
              letterSpacing: .6,
              color: colorScheme.onBackground.tone(colorScheme.brightness == Brightness.dark ? 80 : 40),
            ),
      ),

      cardTheme: CardTheme.of(context).copyWith(
        color: colorScheme.surface,
        elevation: 0,
        margin: const EdgeInsets.fromLTRB(0, xs, 0, xs),
        shape: const RoundedRectangleBorder(),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(side: MaterialStatePropertyAll(BorderSide(color: colorScheme.onPrimary))),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          foregroundColor: colorScheme.onPrimary,
          backgroundColor: colorScheme.primary,
          disabledBackgroundColor: colorScheme.primary.withAlpha(100),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(15)),
          ),
          elevation: 0,
          textStyle: Theme.of(context).textTheme.labelLarge!,
        ),
      ),
      dividerTheme: const DividerThemeData(
        space: 0,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        showDragHandle: true,
        // dragHandleSize: Size(, height),
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        )),
        modalBackgroundColor: colorScheme.surface,
      ),

      menuTheme: MenuThemeData(
        style: MenuStyle(
          backgroundColor: MaterialStatePropertyAll(
            colorScheme.surface,
          ),
        ),
      ),

      // InputDecorationTheme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surface.withAlpha(5),
        contentPadding: const EdgeInsets.symmetric(horizontal: md - xxs, vertical: sm),
        // Title medium was used because it is based on what is the
        // default of style of text in TextField when it is null.
        hintStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: colorScheme.onBackground.withAlpha(50),
              height: 1.5,
            ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(sm),
          borderSide: BorderSide(color: colorScheme.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(sm),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(sm),
          borderSide: BorderSide(
            color: colorScheme.outline.withOpacity(0.08),
          ),
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(color: colorScheme.outline),
        ),
      ),
      // ChipTheme
      chipTheme: ChipThemeData(
        padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 0),
        backgroundColor: colorScheme.onSurface.withAlpha(10),
        side: BorderSide(color: colorScheme.onSurface.withAlpha(20)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        selectedColor: colorScheme.primary,
        labelStyle: Theme.of(context).textTheme.labelMedium!.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: colorScheme.onSurface,
            ),
      ),

      // ToggleButtonTheme
      toggleButtonsTheme: ToggleButtonsThemeData(
        selectedColor: colorScheme.onSurface,
        borderRadius: BorderRadius.circular(20),
        borderColor: Colors.transparent,
        fillColor: colorScheme.onSurface.withAlpha(15),
        selectedBorderColor: colorScheme.onSurface.withAlpha(50),
      ),
      // TabBarTheme
      tabBarTheme: TabBarTheme(
        overlayColor: MaterialStateProperty.all(Colors.transparent),
        indicatorColor: colorScheme.onSurface,
        labelColor: colorScheme.onSurface,
        unselectedLabelColor: colorScheme.onSurface.withAlpha(50),
      ),
    );
  }

  Future<void> initDynamicLinks() async {
    FirebaseDynamicLinks dynamicLinks = FirebaseDynamicLinks.instance;

    dynamicLinks.onLink.listen((dynamicLinkData) {
      final Uri uri = dynamicLinkData.link;
      final queryParams = uri.queryParameters;

      if (queryParams.isNotEmpty) {
        if (queryParams['type'] == 'feed' || queryParams['type'] == 'post') {
          Timer(const Duration(milliseconds: 300), () {
            PostService.instance.showPostViewScreen(
              context: router.routerDelegate.navigatorKey.currentContext!,
              postId: queryParams['id']!,
            );
          });
        } else if (queryParams['type'] == 'user') {
          Timer(const Duration(milliseconds: 300), () {
            UserService.instance.showPublicProfileScreen(
              context: router.routerDelegate.navigatorKey.currentContext!,
              uid: queryParams['id']!,
            );
          });
        } else {
          toast(title: "dyanmic link", message: "Incoming Link :${queryParams.toString()}}");
        }

        //  your code here
      } else {
        toast(title: "dyanmic link", message: "No current dynamic link");
        // your code here
      }
    });

    // final link = await dynamicLink(type: 'post', id: 'jFZIlMWTXhjdJLr2lDCt');
    // print("---> link $link");
  }

  initTranslation() async {
    final ln = (await Devicelocale.currentAsLocale)?.languageCode;
    if (ln != 'ko') return;

    TextService.instance.texts = I18nTexts(
      yes: "예",
      no: "아니오",
      report: "신고",
      chatSingleRoomCreateDialog: "새로운 채팅방이 생성되었습니다. 채팅을 시작하세요!",
      loadButtonDialog: "로드 버튼을 클릭하여 게시물 ID에 제목과 본문을 입력하세요.",
      dismiss: "닫기",
      unfavoriteMessage: "즐겨찾기에서 제거되었습니다.",
      favoriteMessage: "즐겨찾기에 추가되었습니다.",
      follow: "팔로우",
      followMessage: "팔로우되었습니다.",
      unfollow: "언팔로우",
      unfollowMessage: "언팔로우되었습니다.",
      block: "차단",
      blockMessage: "차단되었습니다.",
      unblock: "차단 해제",
      unblockMessage: "차단 해제되었습니다.",
      delete: "삭제",
      cancel: "취소",
      ok: "확인",
      chat: "채팅",
      views: "조회수",
      showMoreComments: "#no 댓글 보기",
      inputTokens: "토큰 입력",
      inputTokensHint: "여러 토큰은 쉼표 (,)로 구분해야 합니다",
      chooseUser: "사용자 선택",
      searchByUid: "uid로 검색",

      // admin appbar title
      titleStatistic: "관리자 통계",
      titleReportList: "관리자 보고서 목록",
      titleCategoryList: "카테고리 목록",
      titleChatRoomList: "관리자 채팅방 목록",
      titleActivityLog: "활동 로그",
      titleNotificationSetting: "알림 설정",
      titleAdminFileList: "관리자 파일 목록",
      titlePushNotification: "푸시 알림",

      // activity log
      // user related
      startAppLog: '#a 앱을 시작했습니다',
      signinLog: "#a 로그인됨",
      signoutLog: "#a 로그 아웃",
      resignLog: "#a 사직하다",
      createUserLog: "#a 계정을 만들었습니다",
      updateUserLog: "#a 업데이트된 프로필",
      likedUserLog: "#a 좋아했다 #b",
      unlikedUserLog: "#a 좋아하지 않음 #b",
      followedUserLog: "#a 팔로우했습니다 #b",
      unfollowedUserLog: "#a 언팔로우하다 #b",
      viewProfileUserLog: "#a 조회했습니다 #b's 프로필",
      roomOpenLog: "#a 님과 채팅방을 열었습니다 #b",
      // activity log post strings
      createPostLog: "#a 글을 올렸어요",
      updatePostLog: "#a 게시물을 업데이트했습니다",
      deletePostLog: "#a 게시물 삭제",
      likedPostLog: "#a 귀하의 게시물을 좋아했습니다.",
      unlikedPostLog: "a#a 포스팅과는 다르게 ",

      // activity log comment strings
      createCommentLog: "#a 댓글을 작성했습니다",
      updateCommentLog: "#a 댓글 업데이트",
      deleteCommentLog: "#a 님이 댓글을 삭제했습니다.",
      likedCommentLog: "#a 님이 댓글을 좋아했습니다.",
      unlikedCommentLog: "#a 님이 댓글을 좋아하지 않았습니다.",
      adminBackFillWarning: '이것은 Supabase의 모든 데이터를 초기화합니다.',
      categoryUpdated: '카테고리가 업데이트되었습니다..',
      categoryUpdatedMessage: "카테고리가 업데이트되었습니다.",

      // label
      labelAll: "모두",
      labelImages: "이미지",
      labelVideos: "비디오",
      labelOthers: "기타",
      labelUserSearch: "사용자 검색",
      labelSearch: "검색",
      labelUser: "사용자",
      users: "사용자",
      labelPost: "게시물",
      labelComment: "댓글",
      labelView: "조회",
      categoryName: "카테고리 이름",
      categoryId: '카테고리 ID',
      categoryPermanentId: "카테고리 (영구 ID)",
      channelIdAndriod: "채널 ID (안드로이드)",
      labelChooseTarget: "대상 선택",
      labelRoomId: "방 ID",
      labelLastActivity: "마지막 활동",
      labelRoomType: "방 유형",
      labelTopic: "주제",
      labelPlatform: "플랫폼",
      labelTokens: "토큰",
      labelSelectPlatform: "플랫폼 선택",
      labelTitle: "제목",
      labelBody: "본문",
      labelSound: "소리",
      labelInputPostId: "#a ID 입력",
      labelInputAnyText: "#a 텍스트를 입력하세요",
      labelNotificationGuide: "푸시 알림 가이드라인",
      labelUserList: "사용자 목록",
      labelTokenList: "토큰 목록",
      labelNotificationType: "알림 유형 선택",

      // buttons

      deleteComment: "댓글 삭제",
      disableUser: "사용자 비활성화",
      markAsResolve: "해결됨으로 표시",
      deletePost: "게시물 삭제",
      update: "업데이트",
      create: "생성",
      sendPushMessage: "푸시 메시지 보내기",

      // share button
      usersIFollow: "내가 팔로우하는 사용자",
      searchResult: "검색 결과",
      searchUser: "사용자 검색",

      // notification setting
      notificationSettingNewComments: "새 댓글",
      notificationSettingProfileVisited: "프로필 방문",
      notificationSettingProfileLiked: "프로필 좋아요",
      notificationSettingPostLiked: "게시물 좋아요",
      notificationSettingCommentLiked: "댓글 좋아요",
      sound: "소리",
      defaultSound: "기본 소리",
      pushNotificationUserHint: "푸시 알림을 보낼 사용자를 선택하십시오",
      pushNotificationTokenHint: "토큰을 받고 푸시 알림을 보낼 사용자를 선택하십시오",
    );
  }

  initFeedService() {
    FeedService.instance.init(
      enable: true,
      enableNotificationOnFollow: true,
    );
  }

  initShareService() {
    ShareService.instance.init(
      uriPrefix: "https://grcapp.page.link",
      appId: "com.grc.grc",
    );
  }

  initUserService() {
    UserService.instance.init(
      adminUid: 'xxx',
      enableNoOfProfileView: true,
      // enableMessagingOnPublicProfileVisit: true,
      enableNotificationOnLike: true,
      onCreate: (User user) async {
        dog("---> onUserCreate: $user");
        SupabaseService.instance.onUserCreate(user);
        MessagingService.instance.subscribeToCustomTopic('allUsers');
      },
      onUpdate: (User user, Map<String, dynamic> data) async {
        dog("onUserUpdate::");
        dog("-----------------> onUserUpdate: $user");

        if (user.me) {
          // only check if the user is logged in.
          // only check if updating my profile.
          user.updateComplete(Athlete.fromUser(user).checkComplete);

          // Update all posts. Add all user field to the post.
          // This is to make sure that the post has the latest user data.
          data.removeWhere((k, v) => Athlete.fields.contains(k) == false);
          PostService.instance.updateAllPostOfUser(user.uid, data: data);
        }
        SupabaseService.instance.onUserUpdate(user);
      },
      onDelete: (User user) async {
        // debugPrint("-----------------> onUserDelete: $user");
        SupabaseService.instance.onUserDelete(user);
      },
      onSignout: (User user) {
        if (providerId == auth.GoogleAuthProvider().providerId) {
          GoogleSignIn().disconnect();
        }
      },
      customize: UserCustomize(
        showPublicProfileScreen: (BuildContext context, {String? uid, User? user}) {
          ///
          /// check if the user enabled on getting push notification when somebody visits his profile.
          /// if yes, then send a push notification to the user.
          final String otherUid = uid ?? user!.uid;

          () async {
            UserSetting? otherUserSettings = await UserSettingService.instance
                .get(uid: otherUid, id: NotificationSettingConfig.disableNotifyOnProfileVisited);

            /// if user setting has `disableNotifyOnProfileVisited` set then dont send notification
            if (otherUserSettings != null) return;

            if (loggedIn && myUid != otherUid) {
              MessagingService.instance.queue(
                title: "Your profile was visited.",
                body: "${my!.name} visit your profile",
                id: myUid,
                uids: [otherUid],
                type: NotificationType.user,
              );
            }
          }();

          return showGeneralDialog(
            context: context,
            pageBuilder: ($, _, __) => GrcPublicProfileScreen(uid: uid, user: user),
          );
        },
      ),
    );

    // Review if needed to move to custom public profile screen.
    // UserService.instance.customize.publicScreenActions = (context, user) => ;
  }

  initChatService() {
    ChatService.instance.init(
      customize: ChatCustomize(
        showChatRoom: ({required BuildContext context, Room? room, User? user}) {
          if (my?.isComplete == false) {
            return warningSnackbar(
                context,
                'Please verify your identity before using chat service.'
                    .tr(ko: '채팅 서비스를 이용하기 전 반드시 본인 인증을 해주시기 바랍니다.'));
          }
          if (my?.isDisabled == true) {
            return warningSnackbar(
                context, 'Your account is disabled. Please contact support.'.tr(ko: '계정이 비활성화 되었습니다. 관리자에게 문의해주세요.'));
          }
          if ((user != null && my!.hasBlocked(user.uid)) ||
              (room != null && room.isSingleChat && my!.hasBlocked(room.otherUserUid))) {
            return warningSnackbar(
                context,
                "You cannot chat with the user because you have blocked the user."
                    .tr(ko: '사용자를 차단했기 때문에 사용자와 채팅할 수 없습니다.'));
          }

          showGeneralDialog(
            context: context,
            pageBuilder: (_, __, ___) {
              return ChatRoomScreen(
                room: room,
                user: user,
              );
            },
          );
        },
        chatRoomAppBarBuilder: ({room, user}) => GrcCustomChatRoomAppBar(room: room, user: user),
        chatMessageListTopBuilder: (context, roomId, firstPageFilled) {
          return FutureBuilder(
            future: Room.get(roomId),
            builder: (context, snapshot) => snapshot.hasData
                ? UserDoc(
                    uid: snapshot.data!.otherUserUid,
                    builder: (other) {
                      return Column(
                        children: [
                          spaceXxxl,
                          UserAvatar(
                            user: other,
                            size: 120,
                            radius: 80,
                          ),
                          spaceMd,
                          Text(
                            'New chat begins with'.tr(ko: '새 채팅은 다음으로 시작됩니다'),
                            style: Theme.of(context).textTheme.labelLarge!.copyWith(
                                  color: colorScheme.onSurface.withAlpha(100),
                                ),
                          ),
                          Text(
                            other.getDisplayName,
                            style: Theme.of(context).textTheme.titleMedium!.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          spaceXs,
                          Theme(
                              data: Theme.of(context).copyWith(
                                  elevatedButtonTheme: ElevatedButtonThemeData(
                                style: ElevatedButton.styleFrom(
                                    elevation: 0,
                                    backgroundColor: colorScheme.inverseSurface
                                        .tone(colorScheme.brightness == Brightness.dark ? 20 : 94),
                                    visualDensity: VisualDensity.compact),
                              )),
                              child: ElevatedButton(
                                onPressed: () {
                                  UserService.instance.showPublicProfileScreen(context: context, user: other);
                                },
                                child: Text(
                                  'View Profile'.tr(ko: '프로필 보기'),
                                  style: Theme.of(context).textTheme.labelMedium!.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: colorScheme.onInverseSurface
                                            .tone(colorScheme.brightness == Brightness.dark ? 100 : 10),
                                      ),
                                ),
                              )),
                          spaceXxxl,
                        ],
                      );
                    },
                  )
                : const SizedBox.shrink(),
          );
        },
        chatRoomMessageBoxBuilder: (room) => GrcChatRoomMessageBox(room: room),
      ),
    );
  }

  initPostService() {
    PostService.instance.init(
      uploadFromFile: false,
      enableSeenBy: true,
      enableNotificationOnLike: true,
      onLike: (Post post, bool isLiked) async {},
      onCreate: (Post post) async {
        // index on supabase.
        // Insert a new row
        SupabaseService.instance.onPostCreate(post);
      },
      onUpdate: (Post post) async {
        // update index on supabase.
        SupabaseService.instance.onPostUpdate(post);
      },
      customize: PostCustomize(
        shareButtonBuilder: (post) => ShareButton(post: post),
        showEditScreen: (context, {String? categoryId, Post? post}) async {
          if (my!.isDisabled) {
            toast(title: 'Disabled', message: 'You are disabled. Please contact support.');
            return null;
          }
          return Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => FeedEditScreen(post: post),
          ));
        },
      ),
    );

    PostService.instance.customize.showPostViewScreen = (BuildContext context, {String? postId, Post? post}) {
      return showGeneralDialog(
        context: context,
        pageBuilder: (context, _, __) => Scaffold(
          appBar: AppBar(
            leading: BackButton(onPressed: () {
              // We no longer need this if create post is not in the bottom tab.
              // AppState.of.updateHomeIndx(0);
              context.pop();
            }),
            title: GrcAppBarTitle(
              title: 'Post'.tr(ko: '게시물'),
            ),
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(top: sm, bottom: lg),
              child: post != null
                  ? SafeArea(
                      child: FeedListPostCard(post: post),
                    )
                  : SafeArea(
                      child: FutureBuilder(
                        future: Post.get(postId!),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState == ConnectionState.waiting) {
                            return const Center(child: CircularProgressIndicator.adaptive());
                          }
                          if (snapshot.hasError) {
                            return Center(child: Text(snapshot.error.toString()));
                          }
                          if (!snapshot.hasData) return const SizedBox.shrink();

                          return FeedListPostCard(
                            post: snapshot.data as Post,
                          );
                        },
                      ),
                    ),
            ),
          ),
        ),
      );
    };
  }

  initCommentService() {
    CommentService.instance.init(
      uploadFromFile: false,
      enableNotificationOnLike: true,
      onCreate: (Comment comment) async {
        // index on supabase.
        // debugPrint("---> onCommentCreate: ${comment.toJson()}");
        SupabaseService.instance.onCommentCreate(comment);
      },
      onUpdate: (Comment comment) async {
        // update index on supabase.
        // debugPrint("---> onCommentUpdate: ${comment.toJson()}");

        SupabaseService.instance.onCommentUpdate(comment);
      },
      customize: CommentCustomize(
        showCommentListBottomSheet: (context, post) => showModalBottomSheet(
          showDragHandle: true,
          isScrollControlled: true,
          context: context,
          builder: (context) => SingleChildScrollView(
            child: SizedBox(
              height: MediaQuery.of(context).size.height * .8,
              child: PagePadding.sm(
                child: FirestoreListView(
                  shrinkWrap: true,
                  query: commentCol.where("postId", isEqualTo: post.id).orderBy("sort"),
                  itemBuilder: (context, QueryDocumentSnapshot snapshot) {
                    final comment = Comment.fromDocumentSnapshot(snapshot);
                    return GrcCommentOneLineListTile(
                      post: post,
                      comment: comment,
                    );
                  },
                ),
              ),
            ),
          ),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(20),
            ),
          ),
          backgroundColor: Theme.of(context).colorScheme.surface,
        ),
        showCommentEditBottomSheet: (context, {comment, required next, parent, post}) {
          return showModalBottomSheet(
            context: context,
            // To prevent the bottom sheet from being hidden by the keyboard.
            isScrollControlled: true,
            // barrierColor: secondary.withOpacity(.5).withAlpha(110),
            isDismissible: true,
            showDragHandle: true,
            builder: (context) => Padding(
              // This padding is important to prevent the bottom sheet from being hidden by the keyboard.
              padding: EdgeInsets.fromLTRB(sizeSm, 0, sizeSm, MediaQuery.of(context).viewInsets.bottom),
              child: SafeArea(
                // SafeArea is needed for Simulator
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: sizeXs),
                    GrcCommentEditBottomSheet(
                      post: post,
                      parent: parent,
                      comment: comment,
                      onEdited: (comment) => Navigator.of(context).pop(comment),
                      uploadLimit: 1,
                    ),
                    // This is for simulator
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  initReportService() {
    ReportService.instance.init(
      customize: ReportCustomize(showReportDialog: ({
        required BuildContext context,
        String? otherUid,
        String? postId,
        String? commentId,
        Function(String id, String type)? onExists,
      }) {
        final info = Report.info(commentId: commentId, postId: postId, otherUid: otherUid);
        return showDialog(
          context: context,
          builder: (context) {
            final reason = TextEditingController();
            return GrcDialog(
              backgroundColor: surface,
              content: Column(
                children: [
                  Text(
                    'Report ${toBeginningOfSentenceCase(info.type)!}'
                        .tr(ko: '${toBeginningOfSentenceCase(info.type)!} 신고'),
                    style: titleLarge,
                  ),
                  spaceSm,
                  Text(
                    'Why do you want to report this ${info.type}? (optional)',
                    style: labelMedium,
                  ),
                  spaceSm,
                  TextField(
                    controller: reason,
                    decoration: const InputDecoration(
                      label: Text('Reason'),
                    ),
                    minLines: 1,
                    maxLines: 5,
                  )
                ],
              ),
              actions: [
                TextButton(
                  key: const Key('ReportModalCancel'),
                  onPressed: () => Navigator.of(context).pop(false),
                  child: Text('Cancel'.tr(ko: '취소')),
                ),
                TextButton(
                  onPressed: () async {
                    await Report.create(reason: reason.text, otherUid: otherUid, postId: postId, commentId: commentId);
                    if (context.mounted) {
                      return Navigator.of(context).pop(true);
                    }
                  },
                  child: Text('Report'.tr(ko: '신고')),
                ),
              ],
            );
          },
        );
      }),
    );
  }

  initMessagingService() {
    MessagingService.instance.init(
      onBackgroundMessage: null,
      customizeTopic: [
        CustomizeMessagingTopic(
          topic: 'allUsers',
          title: 'All',
        ),
        CustomizeMessagingTopic(
          topic: 'coach',
          title: 'Coachs',
        ),
        CustomizeMessagingTopic(
          topic: 'player',
          title: 'Players',
        ),
      ],
      onForegroundMessage: (RemoteMessage message) {
        dog(message.toString());
        // for now 2023-09-15
        // disable display toast for foreground
        // AppService.instance.displayForegroundMessage(message);
      },
      onMessageOpenedFromTerminated: (RemoteMessage message) {
        WidgetsBinding.instance.addPostFrameCallback((duration) async {
          AppService.instance.onMessageTapped(message);
        });
      },
      onMessageOpenedFromBackground: (RemoteMessage message) async {
        AppService.instance.onMessageTapped(message);
      },
      onNotificationPermissionDenied: () {
        toast(
          title: 'Permission Denied',
          message: 'Please allow notification permission to receive push notifications.',
        );
      },
      onNotificationPermissionNotDetermined: () {
        toast(
          title: 'Permission Not Determined',
          message: 'Please allow notification permission to receive push notifications.',
        );
      },
    );

    if (isAndroid) initNotificationChannel();
  }

  initActivityService() {
    ActivityLogService.instance.init(
        // customize: ActivityLogCustomize(
        //     userTimelineBuilder: (activity) => const Text('asd'),
        //     timelineBuilder: (activity) {
        //       return ActivityLogListTiLeItem(
        //         icon: const Icon(Icons.dashboard_customize_outlined),
        //         activity: activity,
        //         message: 'Mall ActivityLogType ${activity.type} ${activity.action} ${activity.postId}',
        //         actor: User.nonExistent(),
        //       );
        //     }),

        //   customLogType: ['mall'],
        //   customize: ActivityLogCustomize(
        //     timelineBuilder: (activity) {
        //       if (activity.type == 'mall') {
        //         return ActivityLogListTiLeItem(
        //           icon: const Icon(Icons.dashboard_customize_outlined),
        //           activity: activity,
        //           message: 'Mall ActivityLogType ${activity.type} ${activity.action} ${activity.postId}',
        //           actor: User.nonExistent(),
        //         );
        //       }
        //       return Container(
        //         color: Colors.red,
        //         height: 100,
        //         width: 100,
        //       );
        //     },
        //   ),
        );
  }
}
