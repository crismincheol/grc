import 'package:integration_test/integration_test.dart';
import 'package:patrol_finders/patrol_finders.dart';
import 'common_test.dart';
import 'test/screenshot_test.dart';

/// 1. login as admin and test with screenshot.
/// 2. login as reviewer and test with screenshot.
/// 3. login as a user and test with screenshot.
///
/// Tests
/// 1. Create a post with youtube video and check if the post is created(properly visible) on the feed. (To show it on the feed, you need to login another user and follow the user and see if it appears on your feed screen.)
/// 2. Create a comment under the post and check if the comment is created(properly visible) on the post.
/// 3. like/unlike
/// 4. favorite/unfavorite and see if it appears on my favorite list.
/// 5. block/unblock and see if it appears on blocked list.
///
///
/// 6. chat
///   - chat with a user
///   - list of chat rooms and see if the user is listed on the list.
///   - see if the chat room is created when you chat with a user.
///   - (X) Send a message to the user and check if the user got the chat message. (don't do this since it's complicated.)
///   - Send a message and see if the message appears on the message list.
///
/// 7. profile
///   - update name, birth year, month, day, sports, position, type, ....
///   - change the subscription on forum, chat room, ...
///
/// 8. settings,
///   -
///
/// 9. When user sign-in for the first time, there is a required information update procedure. Test it.
///   - And see if the `isComplete` field is set properly.
///   - Test on `isComplete` by removing some required information and by completing.
///

late IntegrationTestWidgetsFlutterBinding? binding;
late bool mode;
void theTest({bool screenshot = false, bool? darkmode}) {
  binding = screenshot ? IntegrationTestWidgetsFlutterBinding() : null;

  mode = darkmode ?? false;

  setUpSupabase();
  patrolWidgetTest('Logout', logout);
  patrolWidgetTest('screenshot', screenShootScreen);
  patrolWidgetTest('Logout', logout);
  patrolWidgetTest('Login as a another user', otherUserScreenshot);
  patrolWidgetTest('Logout', logout);
  patrolWidgetTest('Login as a reviewer', testAsTestUser);
}
