import 'dart:async';
import 'dart:js_interop';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:dart_webrtc/dart_webrtc.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:web/web.dart' as web;

import 'whep_media_sink.dart';

WhepMediaSink createWhepMediaSink() => WebWhepMediaSink();

/// Shows a video track on a video element the page captures the frames of,
/// and plays the sound of the audio tracks on a hidden audio element. The
/// renderer owns both elements.
final class WebWhepMediaSink implements WhepMediaSink {
  WebWhepMediaSink() {
    _renderer.addListener(_onRendererChanged);
  }

  final RTCVideoRenderer _renderer = RTCVideoRenderer();

  /// The stream the renderer shows: one stream for every track the server
  /// sends, which the renderer hands to its video and audio elements.
  final MediaStreamWeb _stream = MediaStreamWeb(web.MediaStream(), 'whep');
  final StreamController<Size> _sizes = StreamController<Size>.broadcast();
  final List<MediaStreamTrack> _tracks = [];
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

  /// The element the renderer plays the sound on, once a track with sound
  /// arrived.
  web.HTMLAudioElement? get _audioElement => web.document.getElementById(
    'audio_RTCVideoRenderer-${_renderer.textureId}',
  ) as web.HTMLAudioElement?;

  @override
  Future<void> addTrack(MediaStream stream, MediaStreamTrack track) async {
    if (_disposed || _tracks.contains(track)) return;
    if (track.kind == 'video') {
      // The first video track is the one the server sends the video on.
      if (_videoTrack != null) return;
      _videoTrack = track;
    }
    _tracks.add(track);
    await _renderer.initialize();
    await _stream.addTrack(track);
    await _renderer.setSrcObject(stream: _stream);
    // The video has to flow for its size to become known; the sound stays off.
    await _apply(sound: false);
  }

  @override
  Future<void> setEnabled(bool enabled) async {
    _enabled = enabled;
    await _apply(sound: enabled && _volume > 0);
  }

  @override
  Future<void> setVolume(double volume) async {
    _volume = volume;
    await _renderer.setVolume(volume);
    if (!_enabled) return;
    await _apply(sound: volume > 0);
  }

  @override
  Future<void> play() async {
    final element = _audioElement;
    if (element == null) return;
    try {
      await element.play().toDart;
    } on Object catch (error) {
      if (error.isA<web.DOMException>()) {
        final exception = error as web.DOMException;
        throw PlatformException(
          code: exception.name,
          message: exception.message,
        );
      }
      rethrow;
    }
  }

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
    if (_tracks.isNotEmpty) {
      try {
        await _renderer.setSrcObject(stream: null);
      } on Object {
        // A renderer that was disposed elsewhere has nothing left to detach.
      }
    }
    await _renderer.dispose();
  }

  Future<void> _apply({required bool sound}) async {
    _videoTrack?.enabled = _enabled;
    // A muted element keeps its place in the stream, so the sound can come
    // back without the browser treating it as a new playback.
    _renderer.muted = !sound;
    for (final track in _tracks) {
      if (track.kind == 'audio') track.enabled = sound;
    }
  }
}
