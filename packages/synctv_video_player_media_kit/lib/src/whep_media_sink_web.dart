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
/// and plays the sound of the audio tracks on a hidden element of its own.
final class WebWhepMediaSink implements WhepMediaSink {
  WebWhepMediaSink() {
    _renderer.addListener(_onRendererChanged);
  }

  final RTCVideoRenderer _renderer = RTCVideoRenderer();

  /// The stream the renderer shows: the video track alone. The sound never
  /// reaches the renderer, which would play it on an audio element.
  final MediaStreamWeb _picture = MediaStreamWeb(web.MediaStream(), 'whep');
  final MediaStreamWeb _sound = MediaStreamWeb(web.MediaStream(), 'whep');

  /// The hidden element the sound plays on. A browser lets a muted video
  /// element start before the user interacts with the page; an audio element
  /// it refuses.
  web.HTMLVideoElement? _soundElement;
  final StreamController<Size> _sizes = StreamController<Size>.broadcast();
  final List<MediaStreamTrack> _audioTracks = [];
  MediaStreamTrack? _videoTrack;

  /// The renderer creates its element once. Creating it again leaves the one
  /// the stream plays on without its events.
  bool _rendererInitialized = false;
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
    if (_disposed || track == _videoTrack || _audioTracks.contains(track)) {
      return;
    }
    if (track.kind == 'video') {
      // The first video track is the one the server sends the video on.
      if (_videoTrack != null) return;
      _videoTrack = track;
      if (!_rendererInitialized) {
        _rendererInitialized = true;
        await _renderer.initialize();
      }
      await _picture.addTrack(track);
      _renderer.srcObject = _picture;
      // The video has to flow for its size to become known.
      track.enabled = true;
      return;
    }
    _audioTracks.add(track);
    // No sound is heard before the playback is enabled.
    track.enabled = false;
    await _sound.addTrack(track);
    if (_soundElement == null) {
      _soundElement = _startSoundElement();
    }
  }

  web.HTMLVideoElement _startSoundElement() {
    final sound = _enabled && _volume > 0;
    final element = web.HTMLVideoElement()
      ..id = 'whep-sound-${_renderer.textureId}'
      ..muted = !sound
      ..autoplay = true
      ..setAttribute('playsinline', 'true')
      ..style.display = 'none'
      ..volume = _volume.clamp(0.0, 1.0)
      ..srcObject = _sound.jsStream;
    web.document.body?.append(element);
    for (final track in _audioTracks) {
      track.enabled = sound;
    }
    return element;
  }

  @override
  Future<void> setEnabled(bool enabled) async {
    _enabled = enabled;
    _videoTrack?.enabled = enabled;
    await _applySound(enabled && _volume > 0);
  }

  @override
  Future<void> setVolume(double volume) async {
    _volume = volume;
    _soundElement?.volume = volume.clamp(0.0, 1.0);
    if (!_enabled) return;
    await _applySound(volume > 0);
  }

  @override
  Future<void> play() async {
    final element = _soundElement;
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
    if (_videoTrack != null) {
      try {
        _renderer.srcObject = null;
      } on Object {
        // A renderer that was disposed elsewhere has nothing left to detach.
      }
    }
    _soundElement?.remove();
    _soundElement = null;
    await _renderer.dispose();
  }

  Future<void> _applySound(bool sound) async {
    // A muted element keeps its place in the stream, so the sound can come
    // back without the browser treating it as a new playback.
    _soundElement?.muted = !sound;
    for (final track in _audioTracks) {
      track.enabled = sound;
    }
  }
}
