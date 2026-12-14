import 'package:flutter/widgets.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';

/// Shows the video of a WebRTC stream and plays its sound for a
/// `WhepVideoPlayerRuntime`.
///
/// A sink shows a video track as soon as the track arrives, so that the size
/// of the video becomes known, and keeps every sound off until it is enabled.
abstract interface class WhepMediaSink {
  /// Takes a track the server sends, with the stream it belongs to.
  Future<void> addTrack(MediaStream stream, MediaStreamTrack track);

  /// Shows the video, or blacks it out, and lets the sound be heard or not.
  Future<void> setEnabled(bool enabled);

  /// Sets how loud the sound is, from silent to 1. A silent volume also keeps
  /// the sound off.
  Future<void> setVolume(double volume);

  /// Starts the playback of an enabled sink. A browser refuses it with a
  /// `PlatformException` whose code is `NotAllowedError` until the user
  /// interacts with the page.
  Future<void> play();

  /// The size of the video, whenever it changes.
  Stream<Size> get videoSize;

  /// The surface the video is shown on.
  Widget buildView();

  Future<void> dispose();
}
