import 'dart:io';
import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';
import 'package:video_player/video_player.dart';

class GrcVideoPlayer extends StatefulWidget {
  /// Video player widget that shows a video from the provided [path].
  const GrcVideoPlayer(
    this.path, {
    super.key,
    this.networkPath = false,
    this.fit = BoxFit.contain,
    this.play = true,
    this.mute = true,
    this.showVolumeIcon = false,
    this.enablePausePlayOnTap = true,
  });

  /// The path of the video.
  final String path;
  final bool networkPath;
  final BoxFit fit;
  final bool play;

  /// Initial mute when the video loads.
  final bool mute;
  final bool showVolumeIcon;

  final bool enablePausePlayOnTap;

  @override
  VideoPlayerState createState() => VideoPlayerState();
}

class VideoPlayerState extends State<GrcVideoPlayer> {
  VideoPlayerController? _controller;

  bool isError = false;

  @override
  void initState() {
    super.initState();

    // We should not listen to the controller here,
    // because it will
    // cause the app to lag

    init();
  }

  init() async {
    final CacheManager cacheManager = CacheManager(Config(
      'grcVideoCache',
      stalePeriod: const Duration(days: 1),
    ));

    bool isCached = await cacheManager.getFileFromCache(widget.path).then((value) => value != null);

    if (!isCached) {
      await cacheManager.downloadFile(widget.path);
    }

    if (widget.networkPath) {
      // get the file from cache
      dog('isCached: $isCached');
      _controller = VideoPlayerController.file(
        await cacheManager.getSingleFile(widget.path),
      );

      //
      try {
        await _controller?.initialize();
        _controller?.setLooping(true);
        if (widget.mute) _controller?.setVolume(0);
        widget.play ? _controller?.play() : _controller?.pause();
      } catch (e) {
        dog('got error $e');
        isError = true;
      }
      if (mounted) {
        setState(() {});
      }
    } else {
      _controller = VideoPlayerController.file(
        File(widget.path),
      )..initialize().then((_) {
          if (mounted) {
            setState(() {
              _controller?.setLooping(true);
              if (widget.mute) _controller?.setVolume(0);
              widget.play ? _controller?.play() : _controller?.pause();
            });
          }
        });
    }
  }

  @override
  void dispose() {
    _controller?.pause();
    _controller?.removeListener(() {});
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // dog("video player.dart: ${widget.path}, ${_controller.value.isInitialized}");

    if (_controller == null) return const SizedBox.shrink();
    return _controller!.value.isInitialized
        ? Stack(
            fit: StackFit.expand,
            children: [
              FittedBox(
                fit: widget.fit,
                child: SizedBox(
                  width: _controller?.value.size.width,
                  height: _controller?.value.size.height,
                  child: _controller?.value.hasError == true
                      // To show emptpy container when error occurs
                      // background color is already set in parent container.
                      ? Container()
                      // We might need to have a way to Cache this video
                      : GestureDetector(
                          onTap: widget.enablePausePlayOnTap
                              ? () => setState(() {
                                    if (_controller!.value.isPlaying) {
                                      _controller?.pause();
                                    } else {
                                      _controller?.play();
                                    }
                                  })
                              : null,
                          child: VideoPlayer(_controller!),
                        ),
                ),
              ),
              if (widget.showVolumeIcon)
                Positioned(
                  bottom: xs,
                  right: xs,
                  child: GestureDetector(
                    onTap: () {
                      _controller?.value.volume == 0 ? _controller?.setVolume(1) : _controller?.setVolume(0);
                      setState(() {});
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: onBackground.withOpacity(0.5),
                      ),
                      child: FaIcon(
                        _controller?.value.volume == 0
                            ? FontAwesomeIcons.lightVolumeXmark
                            : FontAwesomeIcons.lightVolume,
                        size: sm,
                        color: background,
                      ),
                    ),
                  ),
                ),
            ],
          )
        // We may add a thumbnail image here while loading.
        : SizedBox(
            width: double.infinity,
            height: 224,
            child: Center(
              child: isError
                  ? const FaIcon(
                      FontAwesomeIcons.thinSquareExclamation,
                      size: xl,
                    )
                  : const CircularProgressIndicator(),
            ),
          );
  }
}
