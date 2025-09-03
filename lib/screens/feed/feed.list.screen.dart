import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';
import 'package:grc/screens/feed/feed.edit.screen.dart';
import 'package:grc/screens/feed/widgets/feed.list.post_card.dart';
import 'package:grc/screens/feed/widgets/feed.list.user_suggestion.dart';
import 'package:grc/services/translation.service.dart';

class FeedListScreen extends StatefulWidget {
  static const String routeName = '/feedList';
  const FeedListScreen({super.key});

  @override
  FeedListScreenState createState() => FeedListScreenState();
}

class FeedListScreenState extends State<FeedListScreen> {
  Athlete? myAthleteData;

  // Map <PostId, CommentSnapshot>
  // This is used to prevent scroll flickering
  // If the scroll still flickers it means there are other streams that are causing the flickering
  //
  // The StreamBuilder under FirestoreStream is causing the flickering because it dispose the state
  // when the widget is out of the screen. So when the widget is back on the screen, it will rebuild
  // and suddenly it will go to SizedBox.shrink() because initially the snapshot is null.
  // Please change this solution if you have better way.
  final Map<String, QuerySnapshot<Object?>> _commentSnapshot = {};

  bool get isDarkMode => Theme.of(context).brightness == Brightness.dark;

  @override
  void initState() {
    super.initState();
    User.get(myUid!).then((user) => setState(() => myAthleteData = Athlete.fromUser(user!)));
    UserService.instance.documentChanges.listen((user) {
      if (user == null) return;
      myAthleteData = Athlete.fromUser(user);
      // We don't have to set state because the top builder rebuilds anyway.
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        floatHeaderSlivers: true,
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              centerTitle: false,
              floating: true,
              title: Padding(
                padding: const EdgeInsets.fromLTRB(xxs, xxs, xs, xxs),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      logoImagePath,
                      width: 40,
                      height: 40,
                      color: isDarkMode ? Theme.of(context).colorScheme.onBackground : null,
                    ),
                    spaceXs,
                    // Text(
                    //   'Feed',
                    //   key: const Key('IACAppBarTitle'),
                    //   style: titleStyle,
                    // ),
                  ],
                ),
              ),

              //  Row(
              //   mainAxisSize: MainAxisSize.min,
              //   children: [
              //     PopupMenuButton(
              //       icon: Padding(
              //         padding: const EdgeInsets.all(0),
              //         child: Row(
              //           children: [
              //             Text(
              //               appName,
              //               key: const Key('IACAppBarTitle'),
              //               style: titleStyle,
              //             ),
              //             spaceSm,
              //             const FaIcon(
              //               FontAwesomeIcons.solidChevronDown,
              //             ),
              //           ],
              //         ),
              //       ),
              //       iconSize: fsMd,
              //       itemBuilder: (context) {
              //         return [
              //           PopupMenuItem(
              //             value: 'public_profile',
              //             child: Text('Public Profile'.tr(ko: '공개 프로필')),
              //           ),
              //           PopupMenuItem(
              //             value: 'block_list',
              //             child: Text('Block List'.tr(ko: '차단 목록')),
              //           ),
              //           PopupMenuItem(
              //             value: 'notification',
              //             child: Text('Notification'.tr(ko: '알림')),
              //           ),
              //           PopupMenuItem(
              //             value: 'menu',
              //             child: Text('Menu'.tr(ko: '메뉴')),
              //           ),
              //         ];
              //       },
              //       onSelected: (value) {
              //         if (value == 'public_profile') {
              //           UserService.instance.showPublicProfileScreen(context: context, uid: myUid!);
              //           return;
              //         }
              //         if (value == 'block_list') {
              //           context.push(MyBlockedUsersScreen.routeName);
              //           return;
              //         }
              //         if (value == 'notification') {
              //           UserService.instance.showPushNotificationSettingScreen(
              //             context: context,
              //           );
              //           return;
              //         }
              //         if (value == 'menu') {
              //           context.push(MenuScreen.routeName);
              //           return;
              //         }
              //       },
              //     ),
              //   ],
              // ),
              actions: [
                // IconButton(
                //   onPressed: () {
                //     context.push(MyLikersScreen.routeName);
                //   },
                //   icon: const FaIcon(FontAwesomeIcons.lightHeart),
                //   visualDensity: VisualDensity.compact,
                //   iconSize: iconLg,
                // ),
                IconButton(
                  key: const Key('FeedMenuButton'),
                  onPressed: () => context.push(FeedEditScreen.routeName),
                  icon: const Padding(
                    padding: EdgeInsets.only(right: xs),
                    child: FaIcon(FontAwesomeIcons.thinSquarePlus),
                  ),
                  iconSize: lg,
                ),
                // TextButton(
                //   onPressed: () => context.push(FeedEditScreen.routeName),
                //   child: Padding(
                //     padding: const EdgeInsets.only(right: xs),
                //     child: Text(
                //       "CREATE".tr(ko: '생성'),
                //       style: Theme.of(context).textTheme.labelLarge!.copyWith(
                //             fontWeight: FontWeight.w800,
                //           ),
                //     ),
                //   ),
                // ),
              ],
            ),
          ];
        },
        body: FeedListView(
          key: const Key('FeedListView'),
          itemBuilder: (Post post, index) {
            if (post.deleted ?? false) return const SizedBox.shrink();
            return FeedListPostCard(
              post: post,
              commentSnapshot: _commentSnapshot,
              noOfCommentLimit: 5,
              onTap: (post) => PostService.instance.showPostViewScreen(context: context, post: post),
            );
          },
          emptyBuilder: (context) {
            // So we can suggest other users to follow
            // We can show a different UI if the user is not following anyone yet
            // Because we cannot add a widget to the top of the list if empty.
            // no matter the number of followings, as long as the feed is empty, we can show this
            //
            // This is not a nested list view. If the feed is empty, this will be shown alone.
            return FeedListView(
              query: postCol.orderBy('createdAt', descending: true),
              topBuilder: (feed) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        left: md,
                      ),
                      child: Text(
                        'Follow users to see feeds.'.tr(ko: '사용자를 팔로우하여 피드를 확인하세요.'),
                        style: labelSmall,
                      ),
                    ),
                    spaceXs,
                    FeedListUserSuggestion(
                      myAthleteData: myAthleteData,
                    ),
                    spaceMd,
                  ],
                );
              },
              itemBuilder: (post, index) {
                return FeedListPostCard(
                  post: post,
                  commentSnapshot: _commentSnapshot,
                  noOfCommentLimit: 5,
                );
              },
            );
          },
          topBuilder: (post) {
            // Should we now remove this?
            // if (myAthleteData?.hasEnoughFollowings == true) {
            //   return const SizedBox.shrink();
            // }
            // Means the the end of the list, next to the last.
            // So we can suggest other users to follow
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                spaceMd,
                FeedListUserSuggestion(
                  myAthleteData: myAthleteData,
                ),
                spaceMd,
                spaceXs,
                const Divider(
                  endIndent: 0,
                  indent: 0,
                  thickness: 0.5,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
