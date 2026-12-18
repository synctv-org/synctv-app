@TestOn('browser')
library;

import 'dart:async';
import 'dart:convert';
import 'dart:js_interop';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dart_webrtc/dart_webrtc.dart'
    show MediaStreamWeb, MediaStreamTrackWeb;
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:media_kit/media_kit.dart';
import 'package:synctv_video_player_media_kit/synctv_video_player_media_kit.dart';
import 'package:video_player_platform_interface/video_player_platform_interface.dart';
import 'package:web/web.dart' as web;

const _frameWidth = 320;
const _frameHeight = 180;

/// The server side of a WHEP session, in the page: a peer connection that
/// sends what a canvas and a tone produce, and answers the offer of a viewer
/// the way a WHEP server does.
class _LoopbackServer implements WhepSignalingTransport {
  RTCPeerConnection? _sender;
  web.HTMLVideoElement? _toneElement;
  Timer? _animation;

  @override
  Future<WhepSignalingReply> post(
    Uri endpoint,
    Map<String, String> headers,
    String offer,
  ) async {
    final sender = await _startSending();
    await sender.setRemoteDescription(RTCSessionDescription(offer, 'offer'));
    final gathered = Completer<void>();
    sender.onIceGatheringState = (state) {
      if (state == RTCIceGatheringState.RTCIceGatheringStateComplete &&
          !gathered.isCompleted) {
        gathered.complete();
      }
    };
    await sender.setLocalDescription(await sender.createAnswer());
    // No candidate travels after the answer: it has to carry them all.
    await gathered.future.timeout(const Duration(seconds: 5));
    final answer = await sender.getLocalDescription();
    return WhepSignalingReply(
      statusCode: 201,
      body: answer?.sdp ?? '',
      location: '/session',
    );
  }

  @override
  Future<WhepSignalingReply> patch(
    Uri resource,
    Map<String, String> headers,
    String candidates,
  ) async => const WhepSignalingReply(statusCode: 204);

  @override
  Future<WhepSignalingReply> delete(
    Uri resource,
    Map<String, String> headers,
  ) async => const WhepSignalingReply(statusCode: 204);

  Future<RTCPeerConnection> _startSending() async {
    if (_sender case final sender?) return sender;
    final canvas = web.HTMLCanvasElement()
      ..width = _frameWidth
      ..height = _frameHeight;
    final drawing = canvas.getContext('2d') as web.CanvasRenderingContext2D;
    _animation = Timer.periodic(const Duration(milliseconds: 40), (tick) {
      drawing.fillStyle = '#202020'.toJS;
      drawing.fillRect(0, 0, _frameWidth, _frameHeight);
      drawing.fillStyle = '#40c4ff'.toJS;
      drawing.fillRect((tick.tick * 8) % _frameWidth, 60, 48, 48);
    });
    final picture = canvas.captureStream(15);

    // A page nobody interacted with lets a muted video element play, and the
    // sound it decodes still fills the stream it is captured into.
    final tone = web.HTMLVideoElement()
      ..muted = true
      ..loop = true
      ..autoplay = true
      ..src = _toneFile
      ..style.display = 'none';
    web.document.body?.append(tone);
    _toneElement = tone;
    await tone.play().toDart;
    // The element has a track to capture once its sound started.
    web.MediaStream sound;
    while (true) {
      sound = tone.captureStream();
      if (sound.getAudioTracks().toDart.isNotEmpty) break;
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }

    final sender = await createPeerConnection({'iceServers': const []});
    await sender.addTrack(
      MediaStreamTrackWeb(picture.getVideoTracks()[0]),
      MediaStreamWeb(picture, 'local'),
    );
    await sender.addTrack(
      MediaStreamTrackWeb(sound.getAudioTracks()[0]),
      MediaStreamWeb(sound, 'local'),
    );
    return _sender = sender;
  }

  Future<void> dispose() async {
    _animation?.cancel();
    await _sender?.close();
    _toneElement?.remove();
  }
}

/// A second of a 440 Hz tone as a WAV file.
String get _toneFile {
  const rate = 8000;
  final bytes = ByteData(44 + rate * 2);
  final data = bytes.buffer.asUint8List();
  void text(int offset, String value) {
    for (var i = 0; i < value.length; i++) {
      data[offset + i] = value.codeUnitAt(i);
    }
  }

  text(0, 'RIFF');
  bytes.setUint32(4, 36 + rate * 2, Endian.little);
  text(8, 'WAVEfmt ');
  bytes.setUint32(16, 16, Endian.little);
  bytes.setUint16(20, 1, Endian.little);
  bytes.setUint16(22, 1, Endian.little);
  bytes.setUint32(24, rate, Endian.little);
  bytes.setUint32(28, rate * 2, Endian.little);
  bytes.setUint16(32, 2, Endian.little);
  bytes.setUint16(34, 16, Endian.little);
  text(36, 'data');
  bytes.setUint32(40, rate * 2, Endian.little);
  for (var i = 0; i < rate; i++) {
    bytes.setInt16(
      44 + i * 2,
      (32767 * math.sin(2 * math.pi * 440 * i / rate)).round(),
      Endian.little,
    );
  }
  return 'data:audio/wav;base64,${base64Encode(data)}';
}

/// Lets the events the session raised reach its listener.
Future<void> _flush() => Future<void>.delayed(Duration.zero);

/// The event of a kind a session raised last.
VideoEvent? _last(List<VideoEvent> events, VideoEventType type) =>
    events.where((event) => event.eventType == type).lastOrNull;

void main() {
  test('a session shows and sounds what another connection sends', () async {
    final server = _LoopbackServer();
    final runtime = WhepVideoPlayerRuntime(1, transport: server);
    final events = <VideoEvent>[];
    final errors = <Object>[];
    final subscription = runtime.events.listen(events.add, onError: errors.add);

    try {
      await runtime.open(
        Media('https://server.example/api/playback-providers/room/live/m/w'),
      );
      await _flush();
      expect(errors, isEmpty);
      final initialized = _last(events, VideoEventType.initialized);
      expect(
        initialized?.size,
        Size(_frameWidth.toDouble(), _frameHeight.toDouble()),
      );
      // Nothing plays before the playback starts.
      expect(
        _last(events, VideoEventType.isPlayingStateUpdate)?.isPlaying,
        isFalse,
      );

      await Future<void>.delayed(const Duration(seconds: 2));
      final stats = await runtime.stats();
      expect(stats.videoFrames, greaterThan(0), reason: 'video decodes');
      expect(stats.audioPackets, greaterThan(0), reason: 'sound arrives');

      // A page nobody interacted with lets a muted playback start.
      await runtime.setVolume(0);
      await runtime.play();
      await _flush();
      expect(errors, isEmpty);
      expect(
        _last(events, VideoEventType.isPlayingStateUpdate)?.isPlaying,
        isTrue,
      );
      await runtime.pause();
      await _flush();
      expect(
        _last(events, VideoEventType.isPlayingStateUpdate)?.isPlaying,
        isFalse,
      );
    } finally {
      await subscription.cancel();
      await runtime.dispose();
      await server.dispose();
    }
  }, timeout: const Timeout(Duration(seconds: 60)));
}
