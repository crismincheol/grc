import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';
import 'package:grc/services/translation.service.dart';

/// GrcCommentEditBottomSheet
///
/// Display a bottom shee for createing or updating a comment.
///
/// Get the post from [widget.post] or postId from the [widget.parent] or
/// [widget.comment] to reflect the latest update of the post. It maybe needed
/// if the post is updated by other users like no of comments.
///
/// Made a custom bottom sheet for comment edit
///
class GrcCommentEditBottomSheet extends StatefulWidget {
  const GrcCommentEditBottomSheet({
    super.key,
    this.post,
    this.parent,
    this.comment,
    this.labelText,
    this.hintText,
    this.onEdited,
    this.padding = const EdgeInsets.all(8),
    this.uploadLimit = 20,
  });

  final Post? post;
  final Comment? parent;

  /// The comment to be updated.
  /// Add this if you want to update a comment.
  /// [post] should be null if this has value.
  final Comment? comment;
  final String? labelText;
  final String? hintText;
  final EdgeInsetsGeometry padding;

  /// This function will be called when the comment is edited including create and update.
  final Function(Comment comment)? onEdited;

  final int uploadLimit;

  @override
  State<GrcCommentEditBottomSheet> createState() => CommentBoxState();
}

class CommentBoxState extends State<GrcCommentEditBottomSheet> {
  TextEditingController content = TextEditingController();

  bool get isCreate => widget.comment == null;
  bool get isUpdate => !isCreate;

  double? progress;
  List<String> urls = [];

  /// On comment creation, the latest [noOfComments] is needed. Or [the issue](https://github.com/thruthesky/grc/issues/22) will happen.
  Post? post;
  StreamSubscription? postSubscription;

  // This will be used to indent the comment and align it with the display name.
  double get userAvatarSize => 40;
  double get userAvatarRadius => userAvatarSize * 3 / 8;

  double get leftAlign => pageSpaceMd + 12;

  @override
  void initState() {
    super.initState();
    if (widget.comment != null) {
      content.text = widget.comment!.content;
      urls = widget.comment!.urls;
    }

    /// [widget.post] has value on comment creation.
    ///
    /// See [the issue](https://github.com/thruthesky/grc/issues/22)
    if (widget.post != null) {
      post = widget.post;
      postSubscription = postDoc(post!.id).snapshots().listen((event) {
        if (event.exists) {
          post = Post.fromDocumentSnapshot(event);
        }
      });
    }
  }

  @override
  void dispose() {
    postSubscription?.cancel();
    content.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(
            left: leftAlign,
            right: pageSpaceMd,
            bottom: sm,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              UserAvatar(
                uid: myUid,
                radius: userAvatarRadius,
                size: userAvatarSize,
              ),
              const SizedBox(width: sm),
              Expanded(
                child: UserText(
                  uid: myUid,
                  field: 'name',
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              // UserAvatar(
              //   uid: myUid!,
              //   key: ValueKey(myUid!),
              // ),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: TextField(
                    key: const Key('CommentEditTextField'),
                    controller: content,
                    minLines: 2,
                    maxLines: 3,
                    style: Theme.of(context).textTheme.bodyMedium,
                    decoration: InputDecoration(
                      border: const OutlineInputBorder(),
                      labelText: widget.labelText ?? 'Comment'.tr(ko: '코멘트'),
                      hintText: widget.hintText ?? 'Write a comment...'.tr(ko: '코멘트 쓰기...'),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            IconButton(
              icon: const FaIcon(FontAwesomeIcons.lightCamera),
              onPressed: () async {
                // check upload limit here
                if (urls.length >= widget.uploadLimit) {
                  // return warningSnackbar(
                  //   context,
                  //   'You can upload only up to ${widget.uploadLimit} files.',
                  // );
                  alert(
                    context: context,
                    title: 'Already uploaded a pic',
                    message: 'You can upload only up to ${widget.uploadLimit} files.',
                  );
                  return;
                }
                dog('Url length: ${urls.length}');
                final url = await StorageService.instance.upload(
                  context: context,
                  progress: (p) => setState(() => progress = p),
                  complete: () {
                    progress = null;
                  },
                  // Updated GRC Comment upload from this.
                  camera: CommentService.instance.uploadFromCamera,
                  gallery: CommentService.instance.uploadFromGallery,
                  file: CommentService.instance.uploadFromFile,
                  // photoCamera: true,
                  // photoGallery: true,
                  // file: true,
                  // gallery: false,
                  // videoCamera: false,
                  // videoGallery: false,
                );

                if (url != null && mounted) {
                  setState(() {
                    urls.add(url);
                  });
                }
              },
            ),
            IconButton(
              key: const Key('CommentEditSendButton'),
              icon: const FaIcon(FontAwesomeIcons.lightPaperPlaneTop),
              onPressed: () async {
                if (content.text.isEmpty && urls.isEmpty) {
                  return warningSnackbar(context, 'Please input a comment.');
                }

                Comment comment;
                if (isCreate) {
                  comment = await Comment.create(
                    post: post!,
                    parent: widget.parent,
                    content: content.text,
                    urls: urls,
                  );
                } else {
                  comment = await widget.comment!.update(
                    content: content.text,
                    urls: urls,
                  );
                }
                content.text = '';
                if (widget.onEdited != null) {
                  await widget.onEdited!(comment);
                }
              },
            ),
          ],
        ),
        // uploading pregress bar
        if (progress != null) ...[
          const SizedBox(height: 4),
          LinearProgressIndicator(value: progress),
          const SizedBox(height: 20),
        ],

        Padding(
          padding: EdgeInsets.only(left: leftAlign),
          child: GridView(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
            ),
            children: urls
                .map((e) => Stack(
                      children: [
                        Positioned(
                          left: 0,
                          right: 0,
                          top: 0,
                          bottom: 0,
                          child: ClipRRect(
                            borderRadius: const BorderRadius.all(Radius.circular(10)),
                            child: CachedNetworkImage(
                              height: 100,
                              width: 100,
                              imageUrl: e,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Positioned(
                          top: 2,
                          right: 2,
                          child: IconButton(
                            style: IconButton.styleFrom(
                              backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
                            ),
                            onPressed: () async {
                              await StorageService.instance.delete(e);
                              setState(() {
                                urls.remove(e);
                              });
                            },
                            icon: const Icon(Icons.delete),
                          ),
                        ),
                      ],
                    ))
                .toList(),
          ),
        ),
        spaceSm,
      ],
    );
  }
}
