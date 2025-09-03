import 'dart:async';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/enums/sport.dart';
import 'package:grc/enums/user_type.enum.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';
import 'package:grc/screens/home/home.screen.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/state/app.state.dart';
import 'package:grc/widgets/grc.video_player.dart';
import 'package:light_compressor/light_compressor.dart';

import 'package:rxdart/rxdart.dart';
import 'package:video_trimmer/video_trimmer.dart';

class FeedEditScreen extends StatefulWidget {
  static const routeName = '/feed_edit';
  const FeedEditScreen({
    super.key,
    this.post,
  });

  final Post? post;

  @override
  State<FeedEditScreen> createState() => _FeedEditScreenState();
}

class _FeedEditScreenState extends State<FeedEditScreen> {
  final LightCompressor lightCompressor = LightCompressor();
  final Trimmer _trimmer = Trimmer();
  bool isPicking = false;

  final title = TextEditingController();
  final content = TextEditingController();
  final youtubeUrl = TextEditingController();

  final inputHashtagController = TextEditingController();

  Athlete? athleteData;

  String? get youtubeId => getYoutubeIdFromUrl(youtubeUrl.text);

  bool get isUpdating => widget.post != null;

  final progress = BehaviorSubject<double?>.seeded(null);
  final urls = BehaviorSubject<List<String>>.seeded([]);

  List<String> urlsForDeletion = [];
  String? videoUrl;
  Set<String> hashtags = {};
  FocusNode hashtagInputFocus = FocusNode();

  Set<String> get autoHashtags => {
        if (athleteData?.sport != null) athleteData!.sport!,
        if (athleteData?.user.type != null) athleteData!.user.type,
        if (athleteData?.positions != null && athleteData?.user.type == UserType.player) ...athleteData!.positions,
      };

  int get requiredNumberOfHashtags => (my?.data['sport'] == Sport.baseball && my?.type == UserType.player) ? 2 : 1;

  // intersection of array
  bool get isHashtagSatisfied =>
      Sport.allHashtags.intersection({...hashtags, ...autoHashtags}).length >= requiredNumberOfHashtags;

  ColorScheme get colorScheme => Theme.of(context).colorScheme;

  @override
  void initState() {
    super.initState();
    init();
  }

  init() {
    if (widget.post != null) {
      setState(() {
        title.text = widget.post!.title;
        content.text = widget.post!.content;
        urls.add(widget.post!.urls);
        urlsForDeletion = [];
        videoUrl = widget.post!.videoUrl;
        youtubeUrl.text = widget.post!.youtubeId;
        hashtags = Set<String>.from(widget.post!.hashtags);
      });
    }
  }

  @override
  void dispose() {
    progress.close();
    urls.close();
    inputHashtagController.dispose();
    title.dispose();
    content.dispose();
    youtubeUrl.dispose();
    hashtagInputFocus.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MyDoc(builder: (user) {
      if (user.isDisabled) {
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Your account is disabled.'.tr(ko: '계정이 비활성화되었습니다'),
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              spaceMd,
              Text(
                'Please contact admin.'.tr(ko: '관리자에게 문의하세요'),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        );
      }
      return Scaffold(
        appBar: AppBar(
          surfaceTintColor: Colors.transparent,
          // backgroundColor: Theme.of(context).colorScheme.inverseSurface,
          titleSpacing: 0,
          leading: IconButton(
            key: const Key('CloseButtonAddScreen'),
            icon: const FaIcon(FontAwesomeIcons.thinXmark),
            iconSize: lg,
            onPressed: () {
              // if  any of urls, videoUrl, hashtags, title, content are not empty, show confirm dialog

              if (urls.value.isNotEmpty ||
                  videoUrl != null && videoUrl!.isNotEmpty ||
                  hashtags.isNotEmpty ||
                  title.text.isNotEmpty ||
                  content.text.isNotEmpty) {
                confirm(
                  context: context,
                  title: 'Discard?'.tr(ko: '취소?'),
                  message: 'Do you want to discard this post?'.tr(ko: '이 게시물을 취소하시겠습니까?'),
                ).then((re) {
                  if (re == true) {
                    if (Navigator.of(context).canPop()) {
                      Navigator.of(context).pop();
                    } else {
                      AppState.of.updateHomeIndx(0);
                      context.go(HomeScreen.routeName);
                    }
                  }
                });
                return;
              }

              if (Navigator.of(context).canPop()) {
                Navigator.of(context).pop();
              } else {
                AppState.of.updateHomeIndx(0);
                context.go(HomeScreen.routeName);
              }
            },
          ),
          leadingWidth: xxl,
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 13),
              child: TextButton(
                key: const Key('PostUpdateShareButton'),
                onPressed: submitPost,
                child: Text(
                  isUpdating ? 'UPDATE'.tr(ko: '저장') : 'SHARE'.tr(ko: '저장'),
                  // style: Theme.of(context).textTheme.bodyLarge!.copyWith(fontWeight: FontWeight.w500),

                  style: Theme.of(context).textTheme.labelLarge!.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
              ),
            ),
          ],
        ),
        body: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.inverseSurface.withOpacity(0.2),
          ),
          child: SingleChildScrollView(
            child: Container(
              margin: const EdgeInsets.all(sm),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.background,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: sm + xs, right: sm + xs, top: sm),
                    child: Row(
                      children: [
                        UserAvatar(
                          user: user,
                          radius: 24,
                          size: 48,
                        ),
                        spaceSm,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              UserText(
                                overflow: TextOverflow.ellipsis,
                                field: 'name',
                                user: user,
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 0.9),
                              ),
                              UserDoc(
                                uid: user.uid,
                                builder: (user) {
                                  final athlete = Athlete.fromUser(user);
                                  if (athlete.sport == null) {
                                    return const SizedBox.shrink();
                                  }
                                  return Text(
                                    (Sport.displayName[athlete.sport!] ?? '').toUpperCase(),
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelMedium
                                        ?.copyWith(color: Theme.of(context).colorScheme.secondary),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: sm + xs, right: sm + xs, top: xs),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        spaceSm,
                        Text('Select photo or video'.tr(ko: '사진 또는 비디오 선택'),
                            style: Theme.of(context).textTheme.labelMedium),
                        if (videoUrl != null && videoUrl!.isNotEmpty)
                          Stack(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  SizedBox(
                                    height: 224,
                                    width: double.maxFinite,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(24),
                                      child: GrcVideoPlayer(
                                        videoUrl!,
                                        networkPath: true,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Positioned(
                                top: xxs,
                                right: xxs,
                                child: IconButton(
                                  style: ButtonStyle(
                                    backgroundColor: MaterialStateProperty.all(colorScheme.onBackground.withAlpha(100)),
                                    shape: MaterialStateProperty.all(const CircleBorder()),
                                  ),
                                  onPressed: () async {
                                    final re = await confirm(
                                        context: context,
                                        title: 'Remove?',
                                        message: 'Do you want to remove this video?');
                                    if (re != true) return;

                                    if (!isUpdating) {
                                      await StorageService.instance.delete(videoUrl!);
                                    }
                                    videoUrl = '';

                                    setState(() {});
                                  },
                                  icon: Icon(
                                    Icons.delete,
                                    color: colorScheme.background,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        spaceSm,
                        if (videoUrl == null || videoUrl!.isEmpty)
                          StreamBuilder<List<String>>(
                            stream: urls.stream,
                            builder: (context, snapshot) {
                              if (urls.value.isEmpty) {
                                return InkWell(
                                  onTap: () {
                                    showUploadModalBottomSheet();
                                  },
                                  child: Container(
                                    height: 224,
                                    width: double.maxFinite,
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).colorScheme.inversePrimary,
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                    child:
                                        const Center(child: FaIcon(FontAwesomeIcons.thinArrowUpFromBracket, size: 30)),
                                  ),
                                );
                              }
                              return GridView.count(
                                physics: const NeverScrollableScrollPhysics(),
                                crossAxisCount: 3,
                                shrinkWrap: true,
                                mainAxisSpacing: xs,
                                crossAxisSpacing: xs,
                                children: [
                                  if (urls.value.isNotEmpty)
                                    for (int index = 0; index < urls.value.length; index++)
                                      Stack(
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(24),
                                            child: CachedNetworkImage(
                                              imageUrl: urls.value[index],
                                              fit: BoxFit.cover,
                                              width: 130,
                                              height: 130,
                                            ),
                                          ),
                                          // delete image
                                          Positioned(
                                            top: xxs,
                                            right: xs,
                                            child: GestureDetector(
                                              onTap: () async {
                                                final re = await confirm(
                                                    context: context,
                                                    title: 'Delete?'.tr(ko: '삭제?'),
                                                    message: 'Do you want to delete this?'.tr(ko: '이 이미지를 삭제하시겠습니까?'));
                                                if (re != true) return;
                                                urls.add([...urls.value]..removeAt(index));
                                                await StorageService.instance.delete(urls.value[index]);
                                                urlsForDeletion.add(urls.value[index]);
                                              },
                                              child: Container(
                                                padding: const EdgeInsets.all(4),
                                                decoration: BoxDecoration(
                                                  color: colorScheme.onSurface.withAlpha(100),
                                                  borderRadius: BorderRadius.circular(20),
                                                ),
                                                child: Icon(
                                                  Icons.delete,
                                                  size: 20,
                                                  color: colorScheme.onSecondary,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                  // upload photo button
                                  InkWell(
                                    key: const Key('UploadPhotoButton'),
                                    borderRadius: BorderRadius.circular(20),
                                    // upload photo logic
                                    onTap: () {
                                      showUploadModalBottomSheet();
                                    },
                                    child: Container(
                                      width: 110,
                                      height: 110,
                                      decoration: BoxDecoration(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .inversePrimary
                                            .tone(colorScheme.brightness == Brightness.dark ? 40 : 91),
                                        borderRadius: BorderRadius.circular(24),
                                      ),
                                      child: const Center(
                                          child: FaIcon(FontAwesomeIcons.thinArrowUpFromBracket, size: 30)),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        StreamBuilder<double?>(
                          stream: progress.stream,
                          builder: (context, snapshot) {
                            if (snapshot.data == null) return const SizedBox();
                            return Padding(
                              padding: const EdgeInsets.only(top: sm),
                              child: LinearProgressIndicator(value: snapshot.data),
                            );
                          },
                        ),
                        spaceXl,
                        TextField(
                          key: const Key('AddPostTitleField'),
                          controller: title,
                          decoration: InputDecoration(
                            label: Text(
                              'Title'.tr(ko: '제목'),
                            ),
                            floatingLabelBehavior: FloatingLabelBehavior.always,
                            hintText: 'Input title...'.tr(ko: '제목을 입력하세요'),
                          ),
                        ),
                        spaceMd,
                        TextField(
                          key: const Key('AddPostDescriptionField'),
                          controller: content,
                          minLines: 3,
                          maxLines: 4,
                          decoration: InputDecoration(
                            label: Text(
                              'Description'.tr(ko: '설명'),
                            ),
                            floatingLabelBehavior: FloatingLabelBehavior.always,
                            hintText: 'Input description'.tr(ko: '설명을 입력하세요'),
                          ),
                        ),
                      ],
                    ),
                  ),
                  MyDoc(
                    builder: (user) {
                      // When user changes the sport, the hashtags should be changed as well.
                      // We have to clear hashtags when sport changes because the user
                      // might have added some hashtags that are not related to the new sport.
                      final athlete = Athlete.fromUser(user);
                      athleteData = athlete;

                      return StatefulBuilder(
                        builder: (context, hashtagsState) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: md + xxxs),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                spaceLg,
                                Text('Hashtags'.tr(ko: '해시태그'), style: Theme.of(context).textTheme.labelMedium),
                                spaceXs,
                                Wrap(
                                  spacing: xs,
                                  children: [
                                    // Auto hashtags
                                    // these are forced hastags
                                    // they are not editable
                                    ...autoHashtags.map(
                                      (tag) => InputChip(
                                        visualDensity: VisualDensity.compact,
                                        padding: const EdgeInsets.symmetric(horizontal: xs + xxs),
                                        label: Text(
                                          tag,
                                        ),
                                      ),
                                    ),
                                    if (athlete.sport != null)
                                      ...Sport.hashtag[athlete.sport]!
                                          .where((e) => autoHashtags.contains(e) == false)
                                          .map(
                                        (tag) {
                                          return InputChip(
                                            padding: const EdgeInsets.symmetric(horizontal: xs + xxs),
                                            showCheckmark: false,
                                            visualDensity: VisualDensity.compact,
                                            label: Text(
                                              tag,
                                              style: TextStyle(
                                                  color: hashtags.contains(tag)
                                                      ? colorScheme.onPrimary
                                                      : colorScheme.onSurface),
                                            ),
                                            selected: hashtags.contains(tag),
                                            onSelected: (re) {
                                              hashtagsState(() {
                                                if (re) {
                                                  hashtags.add(tag);
                                                  return;
                                                }
                                                hashtags.remove(tag);
                                              });
                                            },
                                          );
                                        },
                                      ).toList(),
                                    if (athlete.sport != null)
                                      ...hashtags
                                          .where((e) =>
                                              [...?Sport.hashtag[athlete.sport], ...autoHashtags].contains(e) == false)
                                          .toList()
                                          .map(
                                            (tag) => Chip(
                                              visualDensity: VisualDensity.compact,
                                              padding: const EdgeInsets.symmetric(horizontal: xs + xxs),
                                              backgroundColor: colorScheme.primary,
                                              label: Text(
                                                tag,
                                                style: TextStyle(color: colorScheme.onPrimary),
                                              ),
                                              deleteIconColor: colorScheme.onPrimary,
                                              onDeleted: () {
                                                hashtagsState(() {
                                                  hashtags.remove(tag);
                                                });
                                              },
                                            ),
                                          )
                                          .toList(),
                                    InputChip(
                                      key: const Key('AddPostCustomHashtagButton'),
                                      showCheckmark: false,
                                      padding: const EdgeInsets.symmetric(horizontal: xs + xxs),
                                      visualDensity: VisualDensity.compact,
                                      onSelected: (re) {
                                        showCustomHashtagField(context, hashtagsState);
                                      },
                                      label: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const FaIcon(
                                            FontAwesomeIcons.solidPlus,
                                            size: 14,
                                          ),
                                          spaceXxs,
                                          Text(
                                            'Add'.tr(ko: '추가'),
                                            textAlign: TextAlign.left,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
                  spaceXxl,
                ],
              ),
            ),
          ),
        ),
      );
    });
  }

  Future showUploadModalBottomSheet() {
    return showModalBottomSheet(
        context: context,
        builder: (builder) => SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(xs),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ListTile(
                      leading: const FaIcon(FontAwesomeIcons.thinImage),
                      title: Text('Upload image'.tr(ko: '이미지 업로드')),
                      onTap: () async {
                        context.pop();
                        if (progress.value != null) {
                          toast(
                              title: 'AtHub'.tr(ko: '알림'),
                              message:
                                  'An video upload is already in progress. You can only upload videos without images. Please wait until the current upload finishes.'
                                      .tr(ko: '비디오 업로드가 이미 진행 중입니다. 이미지만 업로드할 수 있습니다. 현재 업로드가 완료될 때까지 기다려주세요.'));
                          return;
                        }
                        final uploadedUrls = await StorageService.instance.uploadMultiple(
                          progress: (progress) => this.progress.add(progress),
                          complete: () => progress.add(null),
                          type: StorageType.post.name,
                        );
                        if (uploadedUrls == null) return;
                        for (final url in uploadedUrls) {
                          if (url == null) continue;
                          urls.add([...urls.value, url]);
                        }
                      },
                    ),
                    ListTile(
                      leading: const FaIcon(FontAwesomeIcons.thinVideo),
                      title: Text('Upload video'.tr(ko: '비디오 업로드')),
                      onTap: () async {
                        context.pop();
                        if (isPicking) {
                          toast(
                              title: 'AtHub',
                              message: 'You already pick a video Please wait until the current upload finishes.');
                          return;
                        }

                        if (urls.value.isNotEmpty) {
                          toast(
                              title: 'AtHub'.tr(ko: '알림'),
                              message: 'You can only upload images without video'.tr(ko: '이미지만 업로드할 수 있습니다'));
                          return;
                        } else if (progress.value != null) {
                          toast(
                              title: 'AtHub'.tr(ko: '알림'),
                              message:
                                  'A video upload is already in progress. Please wait until the current upload finishes.'
                                      .tr(ko: '비디오 업로드가 이미 진행 중입니다. 현재 업로드가 완료될 때까지 기다려주세요.'));
                          return;
                        }
                        videoUpload((url) => setState(() => videoUrl = url));
                      },
                    ),
                  ],
                ),
              ),
            ));
  }

  showCustomHashtagField(BuildContext context, StateSetter hashtagsState) {
    return showModalBottomSheet(
        context: context,
        showDragHandle: true,
        enableDrag: true,
        isScrollControlled: true,
        builder: (context) {
          return SafeArea(
            child: Padding(
              padding: EdgeInsets.fromLTRB(sm, 0, sm, MediaQuery.of(context).viewInsets.bottom),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    key: const Key('AddPostCustomHashtagField'),
                    controller: inputHashtagController,
                    focusNode: hashtagInputFocus,
                    autofocus: true,
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      label: Text(
                        'Custom Hashtags'.tr(ko: '커스텀 해시태그'),
                      ),
                      hintText: 'Enter custom hashtag here...'.tr(ko: '커스텀 해시태그를 입력하세요...'),
                      suffixIcon: IconButton(
                        key: const Key('AddPostCustomHashtagSendButton'),
                        onPressed: () {
                          hashtagsState(() {
                            hashtags.add(inputHashtagController.text.trim());
                            Navigator.pop(context);
                          });
                          inputHashtagController.text = "";
                          hashtagInputFocus.requestFocus();
                        },
                        icon: FaIcon(
                          FontAwesomeIcons.paperPlaneTop,
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ),
                    onSubmitted: (v) {
                      inputHashtagController.text = "";
                      hashtagInputFocus.requestFocus();
                      if (v.trim().isEmpty) return;

                      hashtagsState(() {
                        hashtags.add(v.trim());
                        Navigator.pop(context);
                      });
                    },
                    onChanged: (v) {
                      if (v.endsWith(' ') && v.trim().isNotEmpty) {
                        hashtagsState(() {
                          hashtags.add(v.trim());
                          inputHashtagController.text = "";
                          hashtagInputFocus.requestFocus();
                          Navigator.pop(context);
                        });
                      }
                    },
                  ),
                  spaceLg
                ],
              ),
            ),
          );
        });
  }

  void submitPost() async {
    if (progress.value != null) {
      toast(title: 'Please wait', message: 'Please wait until the upload is complete.');
      return;
    }
    final userAthleteData = Athlete.fromUser(my!);
    if (userAthleteData.isNotCompleteProfile) {
      toast(
        title: 'Must Complete Profile',
        message:
            'To share/update post, you must complete your profile. ${Athlete.missingProfileDetailMessage(userAthleteData.checkMissingProfile)}',
      );
      return;
    }
    if (inputHashtagController.text.trim().isNotEmpty) {
      toast(
          title: 'Custom Hastags Input'.tr(ko: '맞춤 해시태그'),
          message: 'You still have some text in Custom Hashtags Input'.tr(ko: '맞춤 해시태그 입력란에 텍스트가 남아 있습니다'));
      return;
    }
    if (!isHashtagSatisfied) {
      toast(
        title: 'Required Hashtags'.tr(ko: '필수 해시태그'),
        message: 'Please add some required hashtags.'.tr(ko: '필수 해시태그를 추가하세요'),
      );
      return;
    }
    if (content.text.isEmpty) {
      toast(
        title: 'Empty Content'.tr(ko: '빈 콘텐츠'),
        message: 'Please add some text in content.'.tr(ko: '내용에 텍스트를 추가하세요'),
      );
      return;
    }

    // Delete the urls only after pressing share or update
    for (var url in urlsForDeletion) {
      StorageService.instance.delete(url).catchError((e) => toast(title: 'Error'.tr(ko: '오류'), message: e.toString()));
    }

    // This data will add user data to post data
    final data = my?.toMap() ?? {};
    data.removeWhere((k, v) => Athlete.fields.contains(k) == false);

    if (isUpdating) {
      await widget.post!.update(
        title: title.text,
        content: content.text,
        youtubeId: youtubeId,
        videoUrl: videoUrl,
        urls: urls.value.isEmpty ? null : urls.value,
        hashtags: {...hashtags, ...autoHashtags}.toList(),
        data: data,
      );
      if (mounted) Navigator.of(context).pop(widget.post);
      return;
    }
    Post post = await Post.create(
      categoryId: 'feed',
      title: title.text,
      content: content.text,
      videoUrl: videoUrl,
      urls: urls.value.isEmpty ? null : urls.value,
      hashtags: {...hashtags, ...autoHashtags}.toList(),
      data: data,
    );

    if (mounted) {
      if (context.canPop()) context.pop();
      PostService.instance.showPostViewScreen(
        context: context,
        post: post,
        onPressBackButton: (context, post) {
          context.pop(post);
          // It should go to feed screen
          context.go(HomeScreen.routeName);
        },
      );
    }
    // send push notification to my followers
    if (my!.followers.isNotEmpty) {
      MessagingService.instance.queue(
        title: title.text,
        body: content.text,
        id: post.id,
        type: NotificationType.post,
        uids: my!.followers,
      );
    }

    setState(() {
      hashtags = {};
      title.text = '';
      content.text = '';
      videoUrl = '';
      youtubeUrl.text = '';
      urls.add([]);
      urlsForDeletion = [];
    });
  }

// for review
  videoUpload(returnUrl) async {
    FilePickerResult? result;

    // geting the video file from the device i use [FileType.custom] instead of [FileType.video]
    // becuase it has a problem with video files with large files and i think it's a bug in the package or
    // limiation on the package

    try {
      result = await FilePicker.platform.pickFiles(
        type: FileType.video,
        onFileLoading: (isLoading) {},
        allowCompression: false,
      );
    } catch (e) {
      dog('error : $e');
    }

    final PlatformFile? file = result?.files.first;
    if (file?.path == null) return '';
    final String filePath = file!.path!;

    // check the file size and limit the upload to lessthan 100mb
    if (file.size > 100 * 1024 * 1024) {
      toast(title: 'Athub', message: 'The video file size is too large. Please select a smaller file less than 100MB.');
      return '';
    }

    dog('Before Trim --->>>  ${File(filePath).lengthSync()}');

    // video name
    final String videoName = 'GRCVideo_${myUid}_${DateTime.now().millisecondsSinceEpoch}';

    // Load the video into the trimmer
    await _trimmer.loadVideo(videoFile: File(filePath));

    // Trimming video will trim the video in 15 seconds and return the path of the trimmed video

    await _trimmer.saveTrimmedVideo(
      applyVideoEncoding: true,
      startValue: 0,
      endValue: 15000,
      videoFileName: videoName,
      customVideoFormat: 'mp4',
      onSave: ((outputPath) async {
        returnUrl(await videoCompress(trimPath: outputPath!, videoName: videoName));
      }),
    );
  }

  Future<String> videoCompress({required String trimPath, required String videoName}) async {
    File trimerFile = File(trimPath);
    Result? response;

    dog('After Trim --->>>  ${trimerFile.lengthSync()}');

    // the compression of the video file is done in the background
    // display a loading bar while processing

    final StreamSubscription subscription = lightCompressor.onProgressUpdated.listen((lightCompressorProgress) {
      // dog('lightCompressor.onProgressUpdated: $lightCompressorProgress');
      progress.add(lightCompressorProgress / 100);
    });

    try {
      response = await lightCompressor.compressVideo(
        path: trimerFile.path,
        videoQuality: VideoQuality.very_high,
        isMinBitrateCheckEnabled: false,
        video: Video(videoName: videoName, videoBitrateInMbps: 1),
        android: AndroidConfig(
          isSharedStorage: false,
        ),
        ios: IOSConfig(saveInGallery: false),
      );
      progress.add(0);
    } catch (e) {
      // dog('lightCompressor.compressVideo Error: $e');
      toast(title: 'lightCompressor.compressVideo Error', message: e.toString());
      progress.add(null);
    } finally {
      subscription.cancel();
    }
    if (response == null) return '';
    if (response is! OnSuccess) {
      dog('Error/Cancel on Response --->>> $response');
      toast(title: 'Response', message: response.toString());
      return '';
    }
    final String desFile = response.destinationPath;
    dog('Compressed video is saved at: $desFile');
    File compressedFile = File(desFile);
    dog('After Compress --->>>  ${compressedFile.lengthSync()}');

    // upload the compressed file to firebase storage
    final storageRef = FirebaseStorage.instance.ref();
    final fileRef = storageRef.child("users/${myUid!}/${compressedFile.path.split('/').last}");
    final uploadTask = fileRef.putFile(compressedFile);
    uploadTask.snapshotEvents.listen((event) {
      progress.add(event.bytesTransferred / event.totalBytes);
    });
    await uploadTask.whenComplete(() => progress.add(null));

    final url = await fileRef.getDownloadURL();

    final value = await fileRef.getMetadata();

    final contentType = value.contentType;
    final fullPath = value.fullPath;
    final name = value.name;
    final size = value.size;
    final timeCreated = value.timeCreated;

    Storage.create(
      type: StorageType.upload.name,
      url: url,
      contentType: contentType,
      fullPath: fullPath,
      name: name,
      size: size,
      timeCreated: timeCreated,
    );

    return url;
  }
}
