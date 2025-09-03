import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/enums/sport.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';
import 'package:grc/screens/home/home.screen.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/state/app.state.dart';
import 'package:intl/intl.dart';

class ChatScreen extends StatefulWidget {
  static const String routeName = '/chat';
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  ChatRoomListViewController chatRooms = ChatRoomListViewController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Chat'.tr(ko: '채팅'),
          // style: GoogleFonts.charmonman(
          //   fontSize: fsXl,
          //   fontWeight: FontWeight.bold,
          // ),
        ),
        centerTitle: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: xs),
            child: IconButton(
              iconSize: iconLg,
              icon: const FaIcon(FontAwesomeIcons.lightUserPlus),
              onPressed: () {
                AppState.of.updateHomeIndx(3);
                context.go(HomeScreen.routeName);
              },
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            spaceMd,
            InkWell(
              onTap: () {
                AppState.of.updateHomeIndx(4);
                context.go(HomeScreen.routeName);
              },
              child: MyDoc(builder: (my) {
                final athlete = Athlete.fromUser(my);
                return Row(
                  children: [
                    spaceSm,
                    UserAvatar(
                      user: my,
                      size: profileImageSize - 10,
                      radius: 19.2,
                    ),
                    spaceSm,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  my.name,
                                  style: Theme.of(context).textTheme.titleLarge!.copyWith(fontSize: 20),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          spaceXs,
                          Text(
                            my.type == 'coach'
                                ? "${Sport.displayName[athlete.sport] ?? ''} - ${Sport.coachPositionName[athlete.coachPosition ?? '']}"
                                : toBeginningOfSentenceCase(
                                    "${Sport.displayName[athlete.sport] ?? ''} - ${athlete.positionsToString}")!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),

                    // might be better if its icon like a pen
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      onPressed: () {
                        AppState.of.updateHomeIndx(4);
                        context.go(HomeScreen.routeName);
                      },
                      icon: const FaIcon(
                        FontAwesomeIcons.lightCircleChevronRight,
                        size: sm,
                      ),
                    ),

                    spaceXs,
                  ],
                );
              }),
            ),
            spaceLg,
            const Divider(),
            spaceMd,
            Padding(
              padding: const EdgeInsets.only(left: sm, bottom: md),
              child: Text('New Members'.tr(ko: '새로운 회원'), style: Theme.of(context).textTheme.labelMedium),
            ),
            Container(
              padding: const EdgeInsets.only(left: xs),
              height: 90,
              child: UserListView(
                query: User.col.orderBy('createdAt', descending: true).limit(50),
                scrollDirection: Axis.horizontal,
                itemBuilder: (user, index) => Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () => ChatService.instance.showChatRoom(
                        context: context,
                        user: user,
                      ),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: xs),
                        width: 60,
                        height: 60,
                        child: UserAvatar(
                          user: user,
                          size: 48,
                          radius: 19.2,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: sm - xs,
                    ),
                    Container(
                      padding: const EdgeInsets.only(left: xs),
                      width: 60,
                      child: Text(
                        textAlign: TextAlign.center,
                        user.getDisplayName,
                        style: Theme.of(context).textTheme.labelMedium!.copyWith(fontSize: 12),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            spaceMd,
            const Divider(),
            spaceMd,
            ChatRoomListView(
              padding: const EdgeInsets.only(left: sm, right: sm),
              singleChatOnly: true,
              controller: chatRooms,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              pageSize: 100,
              itemExtent: 80,
              itemBuilder: (context, room) => ChatRoomListTile(
                avatarBuilder: (room) => UserAvatar(
                  uid: otherUserUid(room.users),
                  size: 56,
                  radius: 16,
                ),
                dateTimeStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                dateTimeType: DateTimeTextType.abbreviated,
                padding: EdgeInsets.zero,
                contentBuilder: (room) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    UserDoc(
                      uid: otherUserUid(room.users),
                      builder: (_) {
                        return Text(_.name,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(fontSize: 16, fontWeight: FontWeight.w600));
                      },
                    ),
                    SizedBox(
                      width: 175,
                      child: Text(
                        room.lastMessage!.text ?? '',
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(fontWeight: FontWeight.w300),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    )
                  ],
                ),
                room: room,
                onTap: () => chatRooms.showChatRoom(context: context, room: room),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
