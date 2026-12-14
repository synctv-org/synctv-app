import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';

import 'whep_media_sink.dart';

WhepMediaSink createWhepMediaSink() => NativeWhepMediaSink();

/// Shows a video track on a texture the platform renders into. The platform
/// plays the sound of the audio tracks by itself once they are enabled.
final class NativeWhepMediaSink implements WhepMediaSink {
  NativeWhepMediaSink() {
    _renderer.addListener(_onRendererChanged);
  }

  final RTCVideoRenderer _renderer = RTCVideoRenderer();
  final StreamController<Size> _sizes = StreamController<Size>.broadcast();
  final List<MediaStreamTrack> _audioTracks = [];
  MediaStreamTrack? _videoTrack;
  bool _enabled = false;
  double _volume = 1;
  bool _disposed = false;

  void _onRendererChanged() {
    if (_sizes.isClosed) return;
    final width = _renderer.value.width;
    final height = _renderer.value.height;
    if (width > 0 && height > 0) _sizes.add(Size(width, height));
  }

  @override
  Future<void> addTrack(MediaStream stream, MediaStreamTrack track) async {
    if (_disposed) return;
    if (track.kind == 'video') {
      // The first video track is the one the server sends the video on.
      if (_videoTrack != null) return;
      _videoTrack = track;
      await _renderer.initialize();
      await _renderer.setSrcObject(stream: stream, trackId: track.id);
      // The video has to flow for its size to become known.
      track.enabled = true;
      return;
    }
    if (track.kind == 'audio') {
      if (!_audioTracks.contains(track)) _audioTracks.add(track);
      // No sound is heard before the playback is enabled.
      track.enabled = false;
    }
  }

  @override
  Future<void> setEnabled(bool enabled) async {
    _enabled = enabled;
    _videoTrack?.enabled = enabled;
    await _setSoundEnabled(enabled && _volume > 0);
  }

  @override
  Future<void> setVolume(double volume) async {
    _volume = volume;
    if (!_enabled) return;
    await _setSoundEnabled(volume > 0);
    if (volume <= 0) return;
    for (final track in _audioTracks) {
      try {
        await Helper.setVolume(volume, track);
      } on PlatformException catch (error) {
        // The volume of a received track cannot be set on every platform.
        debugPrint('WHEP: the volume of a track stays as it is: $error');
      }
    }
  }

  @override
  Future<void> play() async {}

  @override
  Stream<Size> get videoSize => _sizes.stream;

  @override
  Widget buildView() => RTCVideoView(
    _renderer,
    objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitContain,
  );

  @override
  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    _renderer.removeListener(_onRendererChanged);
    await _sizes.close();
    if (_videoTrack != null) {
      try {
        await _renderer.setSrcObject(stream: null);
      } on Object {
        // A renderer that was disposed elsewhere has nothing left to detach.
      }
    }
    await _renderer.dispose();
  }

  Future<void> _setSoundEnabled(bool enabled) async {
    for (final track in _audioTracks) {
      track.enabled = enabled;
    }
  }
}
