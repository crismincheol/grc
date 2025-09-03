import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';
import 'package:grc/services/translation.service.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter/services.dart';

class ShareButton extends StatelessWidget {
  const ShareButton({
    super.key,
    required this.post,
    this.style,
  });

  final Post post;
  final ButtonStyle? style;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const RotationTransition(
        turns: AlwaysStoppedAnimation(305 / 360),
        child: FaIcon(FontAwesomeIcons.lightPaperPlaneTop),
      ),
      iconSize: iconMd,
      style: style,
      visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
      onPressed: () async {
        // git hub issue https://github.com/users/thruthesky/projects/9/views/29?pane=issue&itemId=40666571
        final text = await ShareService.instance.dynamicLink(
          type: DynamicLink.feed.name,
          id: post.id,
          title: post.title,
          description: post.content.upTo(255),
        );
        ShareService.instance.showBottomSheet(text: text, actions: [
          IconTextButton(
            icon: const Icon(Icons.share),
            label: "Share".tr(ko: '공유'),
            onTap: () async {
              Share.share(
                await ShareService.instance.dynamicLink(
                  type: DynamicLink.feed.name,
                  id: post.id,
                  title: post.title,
                  description: post.content.upTo(255),
                ),
                subject: post.title,
              );
            },
          ),
          IconTextButton(
            icon: const Icon(Icons.copy),
            label: "Copy Link".tr(ko: '링크 복사'),
            onTap: () async {
              final url = await ShareService.instance.dynamicLink(
                type: DynamicLink.feed.name,
                id: post.id,
                title: post.title,
                description: post.content.upTo(255),
              );
              await Clipboard.setData(ClipboardData(text: url));
              if (!context.mounted) return;
              context.pop();
              toast(
                  title: 'Copy to clipboard'.tr(ko: '클립 보드에 복사'),
                  message: "${post.id} ${'was copy to clipboard'.tr(ko: '클립보드에 복사되었습니다')}");
            },
          ),
          // Note, sending message through SMS can be doen by the Share button.
          // IconTextButton(
          //   icon: const Icon(Icons.comment),
          //   label: "Message",
          //   onTap: () {
          //     // Git Hub Issue
          //     // https://github.com/users/thruthesky/projects/9/views/29?pane=issue&itemId=38687424
          //     // Ask for help
          //   },
          // ),
        ]);
      },
    );
  }
}
