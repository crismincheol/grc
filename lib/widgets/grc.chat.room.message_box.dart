import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';

/// Chat Room Message Box
///
/// Use this widget to display chat input box on chat room screen.
///
/// Note that, the [room] property is required, but it cannbe nullable.
/// The [room] property is not used until user input a message and send it or
/// upload a file. So, the [room] must be ready when user send a message or
/// upload a file.
/// This is because to display the message input box as fast as possible even
/// if the room does not exist, it will display the input box first and then
/// on the parent widget, the app must create a chat room and deliver the
/// [room] value to this widget if the room does not exist.
///
///
class GrcChatRoomMessageBox extends StatefulWidget {
  const GrcChatRoomMessageBox({
    super.key,
    required this.room,
  });

  final Room? room;

  @override
  State<StatefulWidget> createState() => _ChatRoomMessageBoxState();
}

class _ChatRoomMessageBoxState extends State<GrcChatRoomMessageBox> {
  final TextEditingController message = TextEditingController();
  double? progress;

  @override
  void dispose() {
    message.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Column(
        children: [
          if (progress != null)
            LinearProgressIndicator(
              value: progress,
            ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.secondary.withAlpha(30),
              border: Border.all(
                width: 0,
                color: Colors.transparent,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  margin: const EdgeInsets.fromLTRB(4, 4, 8, 4),
                  child: ChatRoomMessageBoxUploadButton(
                    room: widget.room,
                    onProgress: (p) => setState(() => progress = p),
                    visualDensity: VisualDensity.compact,
                    icon: FaIcon(
                      FontAwesomeIcons.solidCamera,
                      size: 24,
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                ),
                Expanded(
                  // child: Padding(
                  //   padding: const EdgeInsets.only(bottom: 4.0),
                  child: TextField(
                    controller: message,
                    autofocus: true,
                    decoration: const InputDecoration(
                      // hintText: 'Message',
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                      focusedErrorBorder: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.all(0),
                    ),
                    // maxLines: 5,
                    maxLines: 2,
                    minLines: 1,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  // ),
                ),
                IconButton(
                  key: const Key('ChatSendButton'),
                  onPressed: () async {
                    if (widget.room == null) {
                      toast(title: 'Wait...', message: 'The room is not ready yet.');
                      return;
                    }
                    if (message.text.isEmpty) return;
                    final text = message.text;
                    message.text = '';
                    await ChatService.instance.sendMessage(
                      room: widget.room!,
                      text: text,
                    );
                  },
                  icon: const Padding(
                    padding: EdgeInsets.only(right: 8),
                    child: FaIcon(
                      FontAwesomeIcons.solidPaperPlaneTop,
                      size: 28,
                    ),
                  ),
                ),
              ],
            ),
          ),
          spaceSm,
        ],
      ),
    );
  }
}
