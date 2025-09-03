// GoRouter configuration
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fireflutter/fireflutter.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/screens/about/about.screen.dart';
import 'package:grc/screens/admin/admin.backfill.screen.dart';
import 'package:grc/screens/admin/admin.comment_list.screen.dart';
import 'package:grc/screens/admin/admin.messaging_option.screen.dart';
import 'package:grc/screens/admin/admin.post_list.screen.dart';
import 'package:grc/screens/admin/admin.screen.dart';
import 'package:grc/screens/admin/admin.user_list.screen.dart';
import 'package:grc/screens/admin/admn.statistics.screen.dart';
import 'package:grc/screens/chat/chat.screen.dart';
import 'package:grc/screens/favorite/favorite.screen.dart';
import 'package:grc/screens/feed/feed.edit.screen.dart';
import 'package:grc/screens/feed/feed.list.screen.dart';
import 'package:grc/screens/home/home.screen.dart';
import 'package:grc/screens/menu/menu.screen.dart';
import 'package:grc/screens/search/search.screen.dart';
import 'package:grc/screens/test/test.screen.dart';
import 'package:grc/screens/user/user_activity/user_activity.screen.dart';
import 'package:grc/screens/user/my.blocked_users.screen.dart';
import 'package:grc/screens/user/my.followers.screen.dart';
import 'package:grc/screens/user/my.following.screen.dart';
import 'package:grc/screens/user/my.likers.screen.dart';
import 'package:grc/screens/user/my.viewers.screen.dart';
import 'package:grc/screens/user/profile.screen.dart';
import 'package:grc/screens/entry/entry.screen.dart';
import 'package:grc/screens/user/profile.update.birthday_gender.sceeen.dart';
import 'package:grc/screens/user/profile.update.position.screen.dart';
import 'package:grc/screens/user/required_profile/coach/required_profile.coach_details.league.screen.dart';
import 'package:grc/screens/user/required_profile/coach/required_profile.coach_details.position.screen.dart';
import 'package:grc/screens/user/required_profile/coach/required_profile.coach_details.school.screen.dart';
import 'package:grc/screens/user/required_profile/player/required_profile.player_details.gpa.screen.dart';
import 'package:grc/screens/user/required_profile/required_profile.ready.screen.dart';
import 'package:grc/screens/user/required_profile/required_profile.sport.screen.dart';
import 'package:grc/screens/user/required_profile/player/required_profile.player_details.school_grade_level.screen.dart';
import 'package:grc/screens/user/required_profile/coach/required_profile.coach_details.screen.dart';
import 'package:grc/screens/user/required_profile/required_profile.birthday.screen.dart';
import 'package:grc/screens/user/required_profile/required_profile.gender.screen.dart';
import 'package:grc/screens/user/required_profile/required_profile.name.screen.dart';
import 'package:grc/screens/user/required_profile/required_profile.photo.screen.dart';
import 'package:grc/screens/user/required_profile/required_profile.type.screen.dart';
import 'package:grc/screens/user/resign.screen.dart';

final router = GoRouter(
  // Use initial location to set the first page to load
  // initialLocation: RequiredProfileCoachDetailsScreen.routeName,
  redirect: (context, state) {
    if (state.fullPath == EntryScreen.routeName) return null;
    if (FirebaseAuth.instance.currentUser == null) return EntryScreen.routeName;
    return null;
  },
  routes: [
    GoRoute(
      path: HomeScreen.routeName,
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: FeedListScreen.routeName,
      builder: (context, state) => const FeedListScreen(),
    ),
    GoRoute(
      path: AboutScreen.routeName,
      builder: (context, state) => const AboutScreen(),
    ),
    GoRoute(
      path: EntryScreen.routeName,
      builder: (context, state) => const EntryScreen(),
    ),
    GoRoute(
      path: ProfileScreen.routeName,
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: AboutScreen.routeName,
      builder: (context, state) => const AboutScreen(),
    ),
    GoRoute(
      path: FavoriteScreen.routeName,
      builder: (context, state) => const FavoriteScreen(),
    ),
    GoRoute(
      path: MenuScreen.routeName,
      pageBuilder: (context, state) => const NoTransitionPage<void>(
        child: MenuScreen(),
      ),
    ),
    GoRoute(
      path: ResignScreen.routeName,
      builder: (context, state) => const ResignScreen(),
    ),
    GoRoute(
      path: AdminScreen.routeName,
      builder: (context, state) => const AdminScreen(),
    ),
    GoRoute(
      path: AdminUserListScreen.routeName,
      builder: (context, state) => const AdminUserListScreen(),
    ),
    GoRoute(
      path: AdminPostListScreen.routeName,
      builder: (context, state) => const AdminPostListScreen(),
    ),
    GoRoute(
      path: AdminCommentListScreen.routeName,
      builder: (context, state) => const AdminCommentListScreen(),
    ),
    GoRoute(
      path: AdminStatisticsScreen.routeName,
      builder: (context, state) => const AdminStatisticsScreen(),
    ),
    GoRoute(
      path: AdminMessagingOptionScreen.routeName,
      builder: (context, state) => const AdminMessagingOptionScreen(),
    ),
    GoRoute(
      path: SearchScreen.routeName,
      builder: (context, state) => const SearchScreen(),
    ),
    GoRoute(
      path: ChatScreen.routeName,
      builder: (context, state) => const ChatScreen(),
    ),
    GoRoute(
      path: FeedEditScreen.routeName,
      builder: (context, state) => const FeedEditScreen(),
    ),
    GoRoute(
      path: TestScreen.routeName,
      builder: (context, state) => const TestScreen(),
    ),
    GoRoute(
      path: PublicProfileScreen.routeName,
      builder: (context, state) => const PublicProfileScreen(),
    ),
    GoRoute(
      path: ProfileUpdateBirthdayGender.routeName,
      builder: (context, state) => const ProfileUpdateBirthdayGender(),
    ),
    GoRoute(
      path: ProfileUpdatePositionScreen.routeName,
      builder: (context, state) => const ProfileUpdatePositionScreen(),
    ),
    GoRoute(
      path: RequiredProfileNameScreen.routeName,
      builder: (context, state) => RequiredProfileNameScreen(
        thisScreenOnly: state.extra != null ? (state.extra! as Map<String, dynamic>)['thisScreenOnly'] : false,
      ),
    ),
    GoRoute(
      path: RequiredProfileGenderScreen.routeName,
      builder: (context, state) => const RequiredProfileGenderScreen(),
    ),
    GoRoute(
      path: RequiredProfileBirthdayScreen.routeName,
      builder: (context, state) => const RequiredProfileBirthdayScreen(),
    ),
    GoRoute(
      path: RequiredProfilePhotoScreen.routeName,
      builder: (context, state) => const RequiredProfilePhotoScreen(),
    ),
    GoRoute(
      path: RequiredProfileTypeScreen.routeName,
      builder: (context, state) => RequiredProfileTypeScreen(
        thisScreenOnly: state.extra != null ? (state.extra! as Map<String, dynamic>)['thisScreenOnly'] : false,
      ),
    ),
    GoRoute(
      path: RequiredProfileSportScreen.routeName,
      builder: (context, state) => RequiredProfileSportScreen(
        thisScreenOnly: state.extra != null ? (state.extra! as Map<String, dynamic>)['thisScreenOnly'] : false,
      ),
    ),
    GoRoute(
      path: RequiredProfilePlayerDetailsGpaScreen.routeName,
      builder: (context, state) => RequiredProfilePlayerDetailsGpaScreen(
        thisScreenOnly: state.extra != null ? (state.extra! as Map<String, dynamic>)['thisScreenOnly'] : false,
      ),
    ),
    GoRoute(
      path: RequiredProfilePlayerDetailsSchoolGradeLevelScreen.routeName,
      builder: (context, state) => RequiredProfilePlayerDetailsSchoolGradeLevelScreen(
        thisScreenOnly: state.extra != null ? (state.extra! as Map<String, dynamic>)['thisScreenOnly'] : false,
      ),
    ),
    GoRoute(
      path: RequiredProfileCoachDetailsScreen.routeName,
      builder: (context, state) => const RequiredProfileCoachDetailsScreen(),
    ),
    GoRoute(
      path: RequiredProfileCoachDetailsPositionScreen.routeName,
      builder: (context, state) => const RequiredProfileCoachDetailsPositionScreen(),
    ),
    GoRoute(
      path: RequiredProfileCoachDetailsSchoolScreen.routeName,
      builder: (context, state) => const RequiredProfileCoachDetailsSchoolScreen(),
    ),
    GoRoute(
      path: RequiredProfileCoachDetailsLeagueScreen.routeName,
      builder: (context, state) => const RequiredProfileCoachDetailsLeagueScreen(),
    ),
    GoRoute(
      path: RequiredProfileReadyScreen.routeName,
      builder: (context, state) => const RequiredProfileReadyScreen(),
    ),
    GoRoute(
      path: AdminBackfillScreen.routeName,
      builder: (context, state) => const AdminBackfillScreen(),
    ),
    GoRoute(
      path: ProfileScreen.routeName,
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: MyFollowingScreen.routeName,
      builder: (context, state) => const MyFollowingScreen(),
    ),
    GoRoute(
      path: MyFollowersScreen.routeName,
      builder: (context, state) => const MyFollowersScreen(),
    ),
    GoRoute(
      path: MyBlockedUsersScreen.routeName,
      builder: (context, state) => const MyBlockedUsersScreen(),
    ),
    GoRoute(
      path: MyViewersScreen.routeName,
      builder: (context, state) => const MyViewersScreen(),
    ),
    GoRoute(
      path: MyLikersScreen.routeName,
      builder: (context, state) => const MyLikersScreen(),
    ),
    GoRoute(
      path: UserActivityScreen.routeName,
      pageBuilder: (context, state) => NoTransitionPage<void>(
        key: state.pageKey,
        child: const UserActivityScreen(),
      ),
    ),
  ],
);
