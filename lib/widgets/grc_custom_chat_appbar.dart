import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';
import 'package:intl/intl.dart';

///
class GrcCustomChatRoomAppBar extends StatefulWidget implements PreferredSizeWidget {
  const GrcCustomChatRoomAppBar({
    super.key,
    this.room,
    this.user,
  });

  final Room? room;
  final User? user;

  @override
  final Size preferredSize = const Size.fromHeight(kToolbarHeight);
  @override
  State<GrcCustomChatRoomAppBar> createState() => _GrcCustomChatRoomAppBarState();
}

class _GrcCustomChatRoomAppBarState extends State<GrcCustomChatRoomAppBar> {
  Room? roomData;
  User? otherUserData;

  @override
  void initState() {
    roomData = widget.room;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.room != null) {
      return StreamBuilder<DocumentSnapshot>(
        stream: roomDoc(widget.room!.roomId).snapshots(),
        builder: (context, AsyncSnapshot<DocumentSnapshot> snapshot) {
          if (snapshot.hasError) {
            return AppBar(title: Text(snapshot.error.toString()));
          }
          if (snapshot.connectionState == ConnectionState.waiting && roomData == null) {
            return AppBar(title: const CircularProgressIndicator());
          }
          if (snapshot.hasData) {
            roomData = Room.fromDocumentSnapshot(snapshot.data!);
          }
          return AppBar(
            title: roomData!.isGroupChat
                ? Text(roomData!.name)
                : UserDoc(
                    uid: widget.user?.uid ?? otherUserUid(widget.room!.users),
                    builder: (user) {
                      return _title(context, user);
                    },
                  ),
            actions: _menu(context),
          );
        },
      );
    } else if (widget.user != null) {
      return AppBar(
        title: _title(context, widget.user!),
        actions: _menu(context),
      );
    } else {
      return const SizedBox.shrink();
    }
  }

  // Please review if we really have to separate the widget since it is being reused only here
  Widget _title(BuildContext context, User user) {
    final athlete = Athlete.fromUser(user);
    return Row(
      children: [
        UserAvatar(
          user: user,
          size: 40,
          radius: 19.2,
        ),
        spaceSm,
        SizedBox(
          width: 160,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                user.getDisplayName,
                style: Theme.of(context).textTheme.titleMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (athlete.sport != null)
                Text(
                  toBeginningOfSentenceCase('${(athlete.sport)} - ${athlete.positionsToString}')!,
                  maxLines: 1,
                  style: Theme.of(context).textTheme.labelSmall!.copyWith(
                        color: Theme.of(context).colorScheme.secondary,
                        overflow: TextOverflow.ellipsis,
                      ),
                )
            ],
          ),
        ),
      ],
    );
  }

  // Please review if we really have to separate as a Widget
  List<Widget> _menu(BuildContext context) {
    return [
      Padding(
        padding: const EdgeInsets.only(right: xxs),
        child: IconButton(
          key: const Key('ChatSettings'),
          icon: const FaIcon(FontAwesomeIcons.thinSliders),
          onPressed: () {
            ChatService.instance.openChatRoomMenuDialog(context: context, room: widget.room!);
          },
        ),
      )
    ];
  }
}
