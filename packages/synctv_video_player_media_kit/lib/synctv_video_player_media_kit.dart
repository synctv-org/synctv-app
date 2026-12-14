import 'package:flutter/foundation.dart';
import 'package:media_kit/media_kit.dart';

import 'src/cancellable_media_kit_video_player.dart';

export 'src/cancellable_media_kit_video_player.dart'
    show
        AdaptiveAudioTrackController,
        AdaptiveVideoTrackController,
        BrowserPictureInPictureController,
        CancellableMediaKitVideoPlayer,
        MediaKitVideoPlayerRuntime,
        UserMediaPlaybackActionController,
        WebRtcLiveController,
        syncTvVideoFormatHeader,
        syncTvVideoIceServersHeader,
        syncTvVideoLiveHeader;
export 'src/media_kit_player_handle.dart'
    show MediaKitPlayerHandle, RealMediaKitPlayerHandle;
export 'src/whep_media_sink.dart' show WhepMediaSink;
export 'src/whep_video_player_runtime.dart'
    show
        HttpWhepSignalingTransport,
        WhepSignalingReply,
        WhepSessionStats,
        WhepSignalingTransport,
        WhepVideoPlayerRuntime,
        whepConnectTimeout,
        whepFirstFrameTimeout,
        whepGatheringTimeout,
        whepMediaFormat;
export 'src/video_player_runtime.dart'
    show
        AdaptiveAudioTrackInfo,
        AdaptiveAudioTrackRuntime,
        AdaptiveAudioTrackSnapshot,
        AdaptiveVideoTrackInfo,
        AdaptiveVideoTrackRuntime,
        AdaptiveVideoTrackSnapshot,
        defaultUserMediaSeekOffset,
        PictureInPictureRuntime,
        UserMediaActionsRuntime,
        UserMediaPlaybackAction,
        UserMediaPlaybackActionKind,
        VideoPlayerRuntime,
        VideoPlayerRuntimeFactory;

class SyncTvVideoPlayerMediaKit {
  const SyncTvVideoPlayerMediaKit._();

  /// [whepRuntimeFactory] creates the runtime a live stream over WebRTC
  /// plays on; the app supplies the audio session its platform needs.
  static void ensureInitialized({
    bool android = false,
    bool iOS = false,
    bool macOS = false,
    bool windows = false,
    bool linux = false,
    bool web = false,
    VideoPlayerRuntimeFactory? whepRuntimeFactory,
  }) {
    final enabled = kIsWeb
        ? web
        : switch (defaultTargetPlatform) {
            TargetPlatform.android => android,
            TargetPlatform.iOS => iOS,
            TargetPlatform.macOS => macOS,
            TargetPlatform.windows => windows,
            TargetPlatform.linux => linux,
            TargetPlatform.fuchsia => false,
          };
    if (!enabled) return;
    if (!kIsWeb) MediaKit.ensureInitialized();
    CancellableMediaKitVideoPlayer.registerWith(
      whepRuntimeFactory: whepRuntimeFactory,
    );
  }
}
