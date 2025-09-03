import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patrol_finders/patrol_finders.dart';

import '../common_test.dart';

// test for follow and comment on post
Future<void> followAndCommentOnPost(PatrolTester $) async {
  await followUnfollowUser($);

  // going back to feed
  await $(#HomeFeed).tap();
  await pumpAndDelay($);

  // like/unlike
  await $(#PostCardLikeButton).scrollTo().tap();
  await pumpAndDelay($);
  await $(#PostCardShowLikesButton).scrollTo().tap();
  await pumpAndDelay($);

  await back($);

  await $(#PostCardLikeButton).scrollTo().tap();
  await pumpAndDelay($);

  // create a comment on post
  await $(#PostCardCommentButton).scrollTo().tap();
  await $.pumpAndSettle();
  await Future.delayed(const Duration(seconds: 1));
  await pumpAndSettleAndScreenshot($, 'comment_bottom_sheet');
  await $(#CommentEditTextField).enterText('Test Comment');
  await $.pumpAndSettle();
  await Future.delayed(const Duration(seconds: 1));

  // submiting comment
  await $(#CommentEditSendButton).tap();
  await pumpAndDelay($);
}

// test for youtube post creation
Future<void> creatingYoutubePostTest(PatrolTester $) async {
  // await $(#HomeAdd).tap();
  await $(#MenuAddScreen).tap();
  await Future.delayed(const Duration(seconds: 1));
  await pumpAndSettleAndScreenshot($, 'add_post_screen');
  await Future.delayed(const Duration(seconds: 1));

  // enter test post title
  await $(#AddPostTitleField).enterText('Test Post Title');
  await pumpAndDelay($);
  await $(#AddPostDescriptionField).enterText('Test Post Description');

  // add hashtag
  await $(find.byType(InputChip)).first.tap();
  await pumpAndDelay($);
  await $(find.byType(InputChip)).at(2).first.tap();
  await pumpAndDelay($);

  // add custom hashtag
  await $(#AddPostCustomHashtagButton).scrollTo().tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'add_post_custom_hashtag_sheet');
  await $(#AddPostCustomHashtagField).enterText('testhashtag');
  await pumpAndSettleAndScreenshot($, 'add_cutome_hashtag');
  await $(#AddPostCustomHashtagSendButton).tap();

  // adding youtube video link
  await $(#UploadYoutubeButton).scrollTo(scrollDirection: AxisDirection.up).tap();
  await $.pumpAndSettle();
  await Future.delayed(const Duration(seconds: 1));
  await $(#AddYoutubeVideoField).enterText('https://www.youtube.com/watch?v=yLtpMqvMgdY');
  await $.pumpAndSettle();
  await pumpAndSettleAndScreenshot($, 'add_youtube_video_bottom_sheet');
  await Future.delayed(const Duration(seconds: 1));
  await $(#AddYoutubeButton).tap();
  await pumpAndDelay($);

  await $('Dismiss').tap();
  await pumpAndDelay($);

  // submit and view preview screen for post
  await $(#PostUpdateShareButton).tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'post_preview_screen');
  await $.pumpAndSettle();

  await back($);

  await $(#HomeFeed).tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'post_created_view_on_feed');
  await Future.delayed(const Duration(seconds: 1));

  await editPost($);
  await deleteModal($);
}

// favorite/unfavorite
Future<void> addPostToFavorite(PatrolTester $) async {
  await postFavoriteUnfavorite($);
  await pumpAndSettleAndScreenshot($, 'favorite_screen_with_favorite_post');
  //back to feed
  await back($);
  await $(#MenuHomeScreen).tap();
  await postFavoriteUnfavorite($);
  await pumpAndSettleAndScreenshot($, 'favorite_screen_without_favorite_post');
  // back to feed
  await back($);
  await $(#MenuHomeScreen).tap();
}

// unfaorite and favorite post and opening of favorite screen
Future<void> postFavoriteUnfavorite(PatrolTester $) async {
  await $.pumpAndTrySettle();
  await $(#PostCardFavoriteButton).scrollTo().tap();
  await $.pumpAndSettle();
  await Future.delayed(const Duration(seconds: 1));
  await pumpAndSettleAndScreenshot($, 'post_added_to_favorite');

  // dismiss
  await $('Dismiss').tap();
  await $.pumpAndSettle();
  await Future.delayed(const Duration(seconds: 1));

  await openMenu($);
  await $.pumpAndSettle();
  await Future.delayed(const Duration(seconds: 1));

  // open favorite screen
  await $(#MenuMyFavorites).tap();
  await $.pumpAndSettle();
  await Future.delayed(const Duration(seconds: 1));
}

// test function for block/unblock user
Future<void> blockUser(PatrolTester $) async {
  await blockUnblockUserAndCheckOnBlockList($);
  await pumpAndSettleAndScreenshot($, 'blocked_list_screen_with_blocked_user');
  await back($);
  await $(#MenuHomeScreen).tap();
  await blockUnblockUserAndCheckOnBlockList($);
  await pumpAndSettleAndScreenshot($, 'blocked_list_screen_without_blocked_user');
  await back($);
}

// block user from post card and check on the blocklist
Future<void> blockUnblockUserAndCheckOnBlockList(PatrolTester $) async {
  await $.pumpAndTrySettle();
  await $(#PostCardPopupMenuButton).scrollTo(scrollDirection: AxisDirection.up).tap();
  await $.pumpAndTrySettle();
  await Future.delayed(const Duration(seconds: 1));
  await pumpAndSettleAndScreenshot($, 'post_card_popup_menu');

  await $(#PostCardPopUpBlockButton).tap();
  await $.pumpAndSettle();
  await Future.delayed(const Duration(seconds: 2));

  await $('Dismiss').tap();
  await $.pumpAndSettle();
  await Future.delayed(const Duration(seconds: 1));

  await openMenu($);
  await $.pumpAndSettle();
  await Future.delayed(const Duration(seconds: 1));

  // open block screen
  await $(#MenuBlockedList).scrollTo().tap();
  await $.pumpAndSettle();
  await Future.delayed(const Duration(seconds: 1));
}

// delete post and check if it is deleted
Future<void> deletePostTest(PatrolTester $) async {}

Future<void> showCommentBottomSheet(PatrolTester $) async {
  await $(#MenuHomeScreen).tap();
  await $(#PostCardShowMoreCommentsButton).first.scrollTo().tap();

  await pumpAndSettleAndScreenshot($, 'comment_bottom_sheet');
  await Future.delayed(const Duration(seconds: 1));
  await $.tester.tapAt(const Offset(20, 20));

  // await $.dragUntilVisible(finder: $(#HomeFeed), view: $(#CommentListBottomSheet), moveStep: const Offset(0, 500));
  await pumpAndDelay($);
  await reportModal($);
}

// follow and unfollow user test function
Future<void> followUnfollowUser(PatrolTester $) async {
  await $(#HomeSearch).tap();

  await $(#UserSearchTextField).tap();
  await pumpAndDelay($);
  await $(#UserSearchTextField).enterText('Admin Grc');
  await pumpAndDelay($);
  await pumpAndDelay($);

  await $(#UserSearchFollowButton).tap();
  await $.pumpAndSettle();
}

Future<void> showDynamicLink(PatrolTester $) async {
  await $(#HomeFeed).tap();
  await pumpAndDelay($);

  await $(find.byIcon(Icons.share)).first.scrollTo().tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'share_post_bottom_sheet');
}

Future<void> editPost(PatrolTester $) async {
  await $(#PostCardPopupMenuButton).tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'post_card_popup_menu');
  await $(#PostCardPopUpEditButton).tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'edit_post_screen');

  await $(#CloseButtonAddScreen).tap();
}

Future<void> deleteModal(PatrolTester $) async {
  await $(#PostCardPopupMenuButton).tap();
  await pumpAndDelay($);

  await $(#PostCardPopUpDeleteButton).tap();
  await pumpAndDelay($);

  await pumpAndSettleAndScreenshot($, 'delete_post_modal');

  await $(#ConfirmNoButton).tap();
  await pumpAndDelay($);
}

Future<void> reportModal(PatrolTester $) async {
  await $(find.byIcon(Icons.more_horiz)).first.scrollTo().tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'popup_menu');

  await $('Report').tap();
  await pumpAndDelay($);
  await pumpAndSettleAndScreenshot($, 'report_post_modal');

  await $(#ReportModalCancel).tap();
}
