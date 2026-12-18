import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:media_kit/media_kit.dart';
import 'package:synctv_video_player_media_kit/src/cancellable_media_kit_video_player.dart';
import 'package:synctv_video_player_media_kit/src/whep_video_player_runtime.dart';
import 'package:video_player_platform_interface/video_player_platform_interface.dart';

const _endpoint =
    'https://server.example/api/playback-providers/room/live/media/whep';

class _Track extends MediaStreamTrack {
  _Track(this.trackId, this.trackKind);

  final String trackId;
  final String trackKind;
  bool _enabled = true;

  @override
  String? get id => trackId;

  @override
  String? get kind => trackKind;

  @override
  String? get label => '';

  @override
  bool get enabled => _enabled;

  @override
  set enabled(bool value) => _enabled = value;

  @override
  bool get muted => false;

  @override
  Future<void> stop() async {}

  @override
  Future<void> dispose() async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Stream extends MediaStream {
  _Stream(String id, this.tracks) : super(id, 'remote');

  final List<MediaStreamTrack> tracks;

  @override
  List<MediaStreamTrack> getTracks() => tracks;

  @override
  List<MediaStreamTrack> getVideoTracks() =>
      tracks.where((track) => track.kind == 'video').toList();

  @override
  List<MediaStreamTrack> getAudioTracks() =>
      tracks.where((track) => track.kind == 'audio').toList();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Transceiver extends RTCRtpTransceiver {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// A transceiver a test connection was asked for.
typedef _Added = (RTCRtpMediaType?, TransceiverDirection?);

/// A request with candidates a test server was sent.
typedef _Patch = (Uri, String);

/// The connection the platform would create, as a test drives it.
class _Peer extends RTCPeerConnection {
  final added = <_Added>[];
  final List<String> candidates = [];
  RTCSessionDescription? remoteAnswer;
  bool offerCreated = false;
  bool closed = false;

  /// Holds the answer back, for a session that is disposed under way.
  Completer<void>? answerGate;

  @override
  Future<RTCRtpTransceiver> addTransceiver({
    MediaStreamTrack? track,
    RTCRtpMediaType? kind,
    RTCRtpTransceiverInit? init,
  }) async {
    added.add((kind, init?.direction));
    return _Transceiver();
  }

  @override
  Future<RTCSessionDescription> createOffer([
    Map<String, dynamic>? constraints,
  ]) async {
    offerCreated = true;
    return RTCSessionDescription('v=0\r\noffer', 'offer');
  }

  @override
  Future<void> setLocalDescription(RTCSessionDescription description) async {}

  @override
  Future<RTCSessionDescription?> getLocalDescription() async =>
      RTCSessionDescription(
        ['v=0\r\noffer', ...candidates.map((line) => 'a=$line')].join('\r\n'),
        'offer',
      );

  @override
  Future<void> setRemoteDescription(RTCSessionDescription description) async {
    remoteAnswer = description;
    await answerGate?.future;
  }

  @override
  Future<void> close() async {
    closed = true;
  }

  @override
  Future<List<StatsReport>> getStats([MediaStreamTrack? track]) async => [
    StatsReport('video', 'inbound-rtp', 0, {
      'kind': 'video',
      'bytesReceived': 4096,
      'packetsReceived': 4,
      'framesDecoded': 12,
    }),
    StatsReport('audio', 'inbound-rtp', 0, {
      'kind': 'audio',
      'bytesReceived': 800,
      'packetsReceived': 2,
    }),
    StatsReport('codec', 'codec', 0, {}),
  ];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);

  /// The server sends its video and its sound.
  void sendMedia({bool video = true, bool audio = true}) {
    if (video) {
      onTrack?.call(
        RTCTrackEvent(
          track: _Track('video-track', 'video'),
          streams: [
            _Stream('video', [_Track('video-track', 'video')]),
          ],
        ),
      );
    }
    if (audio) {
      onTrack?.call(
        RTCTrackEvent(
          track: _Track('audio-track', 'audio'),
          streams: [
            _Stream('audio', [_Track('audio-track', 'audio')]),
          ],
        ),
      );
    }
  }

  void connect() => onConnectionState?.call(
    RTCPeerConnectionState.RTCPeerConnectionStateConnected,
  );

  void state(RTCPeerConnectionState value) => onConnectionState?.call(value);

  void gather(String candidate) {
    candidates.add(candidate);
    onIceCandidate?.call(RTCIceCandidate(candidate, '0', 0));
  }

  void finishGathering() => onIceGatheringState?.call(
    RTCIceGatheringState.RTCIceGatheringStateComplete,
  );
}

class _Transport implements WhepSignalingTransport {
  WhepSignalingReply reply = const WhepSignalingReply(
    statusCode: 201,
    body: 'v=0\r\nanswer',
    location: '/api/playback-providers/room/live/media/whep/session-1',
  );

  /// Holds the offer back, for a session that is disposed under way.
  Completer<void>? postGate;
  final offers = <String>[];
  final patches = <_Patch>[];
  Map<String, String> headers = const {};
  final deletions = <Uri>[];

  /// What the server answers to ending the session: no such session any more
  /// (404), or ended (204).
  int deleteStatus = 204;

  /// What asking the server to end the session fails with.
  Object? deleteError;

  @override
  Future<WhepSignalingReply> post(
    Uri endpoint,
    Map<String, String> headers,
    String offer,
  ) async {
    this.headers = headers;
    offers.add(offer);
    await postGate?.future;
    return reply;
  }

  @override
  Future<WhepSignalingReply> patch(
    Uri resource,
    Map<String, String> headers,
    String candidates,
  ) async {
    patches.add((resource, candidates));
    return const WhepSignalingReply(statusCode: 204);
  }

  @override
  Future<WhepSignalingReply> delete(
    Uri resource,
    Map<String, String> headers,
  ) async {
    deletions.add(resource);
    if (deleteError case final error?) throw error;
    return WhepSignalingReply(statusCode: deleteStatus);
  }
}

/// The surface a test drives, following the contract of a real one: a video
/// shows once it is enabled, and its sound is heard once it is enabled at a
/// volume above silence.
class _Sink implements WhepMediaSink {
  final sizes = StreamController<Size>.broadcast();
  final tracks = <String>[];
  bool? enabled;
  double? volume;
  int plays = 0;

  /// Whether the sound of the stream was on when the playback last started.
  bool? audibleAtPlay;
  bool disposed = false;

  /// What starting the playback fails with.
  Object? playError;

  /// Whether the sound of the stream is heard.
  bool get audible => enabled == true && (volume ?? 1) > 0;

  @override
  Future<void> addTrack(MediaStream stream, MediaStreamTrack track) async {
    tracks.add(track.id ?? '');
  }

  @override
  Future<void> setEnabled(bool value) async {
    enabled = value;
  }

  @override
  Future<void> setVolume(double value) async {
    volume = value;
  }

  @override
  Future<void> play() async {
    plays++;
    audibleAtPlay = audible;
    if (playError case final error?) throw error;
  }

  @override
  Stream<Size> get videoSize => sizes.stream;

  @override
  Widget buildView() => const SizedBox.shrink();

  @override
  Future<void> dispose() async {
    disposed = true;
    await sizes.close();
  }
}

/// A WHEP session with a platform and a server a test drives by hand.
class _Harness {
  _Harness({
    Duration connectTimeout = const Duration(seconds: 5),
    Duration firstFrameTimeout = const Duration(seconds: 5),
    Duration gatheringTimeout = Duration.zero,
  }) {
    runtime = WhepVideoPlayerRuntime(
      1,
      transport: transport,
      createConnection: (received) async {
        configuration ??= received;
        return peer;
      },
      sink: sink,
      connectTimeout: connectTimeout,
      firstFrameTimeout: firstFrameTimeout,
      gatheringTimeout: gatheringTimeout,
    );
    subscription = runtime.events.listen(events.add, onError: errors.add);
  }

  final peer = _Peer();
  final sink = _Sink();
  final transport = _Transport();
  final events = <VideoEvent>[];
  final errors = <Object>[];
  late final WhepVideoPlayerRuntime runtime;
  late final StreamSubscription<VideoEvent> subscription;

  /// What the session asked the platform for.
  Map<String, dynamic>? configuration;

  Future<void> open({
    String uri = _endpoint,
    Map<String, String> headers = const {'authorization': 'Bearer token'},
    List<Object?>? iceServers,
  }) => runtime.open(
    Media(
      uri,
      httpHeaders: headers,
      extras: {whepIceServersExtra: ?iceServers},
    ),
  );

  /// The stream arrives: the server sends its media, its video shows a
  /// frame, and the connection is established.
  void arrive({
    bool video = true,
    bool audio = true,
    bool frame = true,
    bool connect = true,
  }) {
    peer.sendMedia(video: video, audio: audio);
    if (video && frame) sink.sizes.add(const Size(1280, 720));
    if (connect) peer.connect();
  }

  /// Lets the session run until the viewer described the stream it asks for.
  Future<void> described() async {
    while (!peer.offerCreated) {
      await Future<void>.delayed(Duration.zero);
    }
  }

  /// Lets the session run until its offer went out.
  Future<void> offered() async {
    while (transport.offers.isEmpty) {
      await Future<void>.delayed(Duration.zero);
    }
  }

  /// Lets the session run until its offer went out and the answer was taken.
  Future<void> answered() async {
    while (transport.offers.isEmpty || peer.remoteAnswer == null) {
      await Future<void>.delayed(Duration.zero);
    }
    await Future<void>.delayed(Duration.zero);
  }

  /// Lets the events the session raised reach the player.
  Future<void> flush() => Future<void>.delayed(Duration.zero);

  Future<void> dispose() async {
    await runtime.dispose();
    await subscription.cancel();
  }
}

VideoEvent? _eventOf(_Harness harness, VideoEventType type) =>
    harness.events.where((event) => event.eventType == type).lastOrNull;

/// Opens a stream that arrives, and lets the player see it.
Future<_Harness> _playing({
  bool video = true,
  bool audio = true,
  bool play = true,
}) async {
  final harness = _Harness();
  final opening = harness.open();
  await harness.answered();
  harness.arrive(video: video, audio: audio);
  await opening;
  if (play) await harness.runtime.play();
  await harness.flush();
  expect(harness.errors, isEmpty);
  return harness;
}

void main() {
  test(
    'a session offers to receive the video and the sound of a stream',
    () async {
      final harness = _Harness();
      final opening = harness.open();
      await harness.answered();
      expect(harness.transport.offers, ['v=0\r\noffer']);
      expect(harness.transport.headers, {'authorization': 'Bearer token'});
      expect(harness.peer.added, [
        (RTCRtpMediaType.RTCRtpMediaTypeVideo, TransceiverDirection.RecvOnly),
        (RTCRtpMediaType.RTCRtpMediaTypeAudio, TransceiverDirection.RecvOnly),
      ]);

      harness.arrive();
      await opening;
      await harness.flush();

      expect(harness.peer.remoteAnswer?.sdp, 'v=0\r\nanswer');
      expect(harness.sink.tracks, ['video-track', 'audio-track']);
      final initialized = _eventOf(harness, VideoEventType.initialized);
      expect(initialized?.size, const Size(1280, 720));
      expect(initialized?.duration, Duration.zero);
      // Nothing is shown or heard before the playback starts.
      expect(harness.sink.enabled, isFalse);
      expect(
        _eventOf(harness, VideoEventType.isPlayingStateUpdate)?.isPlaying,
        isFalse,
      );
      await harness.dispose();
    },
  );

  test('playback starts and stops with the tracks of the stream', () async {
    final harness = await _playing();
    await harness.runtime.setVolume(0.4);
    await harness.runtime.play();

    expect(harness.sink.enabled, isTrue);
    expect(harness.sink.audible, isTrue);
    expect(harness.sink.volume, 0.4);
    expect(
      _eventOf(harness, VideoEventType.isPlayingStateUpdate)?.isPlaying,
      isTrue,
    );

    await harness.runtime.pause();
    await harness.flush();
    expect(harness.sink.enabled, isFalse);
    expect(harness.sink.audible, isFalse);
    expect(
      _eventOf(harness, VideoEventType.isPlayingStateUpdate)?.isPlaying,
      isFalse,
    );
    // A live stream has nothing to seek in, and plays at its own pace.
    await harness.runtime.seekTo(const Duration(minutes: 5));
    await harness.runtime.setPlaybackSpeed(2);
    await harness.runtime.setLooping(true);
    await harness.dispose();
  });

  test(
    'a volume set before the stream arrives applies once it plays',
    () async {
      final harness = _Harness();
      final opening = harness.open();
      await harness.answered();
      await harness.runtime.setVolume(0);
      await harness.runtime.play();
      harness.arrive();
      await opening;

      // A silent volume keeps the sound off.
      expect(harness.sink.enabled, isTrue);
      expect(harness.sink.audible, isFalse);
      // The sound was off when the playback started: a browser refuses to
      // start it otherwise before the user interacts with the page.
      expect(harness.sink.audibleAtPlay, isFalse);
      await harness.runtime.setVolume(0.7);
      expect(harness.sink.audible, isTrue);
      await harness.dispose();
    },
  );

  test(
    'a muted playback the browser refused starts once its volume is zero',
    () async {
      final harness = await _playing();
      harness.sink.playError = PlatformException(code: 'NotAllowedError');
      await harness.runtime.pause();

      await expectLater(
        harness.runtime.play(),
        throwsA(isA<PlatformException>()),
      );
      expect(harness.sink.enabled, isFalse);
      expect(harness.sink.audibleAtPlay, isTrue);

      harness.sink.playError = null;
      await harness.runtime.setVolume(0);
      await harness.runtime.play();
      expect(harness.sink.enabled, isTrue);
      expect(harness.sink.audibleAtPlay, isFalse);
      await harness.dispose();
    },
  );

  test('the candidates a viewer gathered go with its offer', () async {
    final harness = _Harness(gatheringTimeout: const Duration(seconds: 1));
    final opening = harness.open();
    await harness.described();
    harness.peer.gather('candidate:1 1 udp 1 192.0.2.1 1000 typ host');
    harness.peer.gather('candidate:2 1 udp 1 192.0.2.1 1001 typ host');
    harness.peer.finishGathering();
    await harness.answered();
    harness.arrive();
    await opening;

    expect(harness.transport.offers.single, contains('a=candidate:1'));
    expect(harness.transport.offers.single, contains('a=candidate:2'));
    // Everything the viewer has was in the offer: nothing trickles after it.
    expect(harness.transport.patches, isEmpty);
    await harness.dispose();
  });

  test(
    'candidates gathered after the offer trickle to the session resource',
    () async {
      final harness = await _playing();
      harness.peer.gather('candidate:1 1 udp 1 192.0.2.1 1000 typ host');
      harness.peer.gather('candidate:2 1 udp 1 192.0.2.1 1001 typ host');
      await Future<void>.delayed(whepCandidateBatchDelay * 3);
      harness.peer.finishGathering();
      await Future<void>.delayed(whepCandidateBatchDelay * 3);

      // Each request carries the candidates that arrived together, and the
      // last one tells the server that no candidate follows.
      expect(harness.transport.patches, hasLength(2));
      final (resource, body) = harness.transport.patches.first;
      expect(resource.toString(), endsWith('/whep/session-1'));
      expect(body, contains('a=candidate:1'));
      expect(body, contains('a=candidate:2'));
      expect(body, isNot(contains('a=end-of-candidates')));
      expect(harness.transport.patches.last.$2, 'a=end-of-candidates\r\n');
      await harness.dispose();
    },
  );

  // The browser has no local server socket to receive the requests.
  test('the signaling requests state what they carry', () async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(server.close);
    final received = <(String, String?, String?, String)>[];
    server.listen((request) async {
      received.add((
        request.method,
        request.headers.contentType?.mimeType,
        request.headers.value('authorization'),
        await utf8.decoder.bind(request).join(),
      ));
      request.response.statusCode = request.method == 'POST' ? 201 : 204;
      if (request.method == 'POST') {
        request.response.headers.set(
          'Location',
          '/api/playback-providers/room/live/media/whep/session-1',
        );
      }
      await request.response.close();
    });
    final transport = HttpWhepSignalingTransport();
    final endpoint = Uri.parse('http://127.0.0.1:${server.port}/whep');
    const headers = {'authorization': 'Bearer token'};

    final opened = await transport.post(endpoint, headers, 'v=0 offer');
    final resource = endpoint.resolve(opened.location!);
    final patched = await transport.patch(resource, headers, 'a=candidate:1');
    final deleted = await transport.delete(endpoint, headers);

    expect(opened.statusCode, 201);
    expect(patched.statusCode, 204);
    expect(deleted.statusCode, 204);
    // A server refuses a candidate fragment that states another type.
    expect(received, [
      ('POST', 'application/sdp', 'Bearer token', 'v=0 offer'),
      (
        'PATCH',
        'application/trickle-ice-sdpfrag',
        'Bearer token',
        'a=candidate:1',
      ),
      ('DELETE', null, 'Bearer token', ''),
    ]);
  }, skip: kIsWeb);

  test('the ICE servers of the media go into the connection', () async {
    final harness = _Harness();
    final opening = harness.open(
      iceServers: [
        {'urls': 'stun:stun.example:3478'},
      ],
    );
    await harness.answered();
    harness.arrive();
    await opening;

    expect(harness.configuration, {
      'iceServers': [
        {'urls': 'stun:stun.example:3478'},
      ],
      'sdpSemantics': 'unified-plan',
    });
    await harness.dispose();
  });

  test(
    'an offer the server refuses fails the session with its status',
    () async {
      final harness = _Harness();
      harness.transport.reply = const WhepSignalingReply(
        statusCode: 400,
        body: 'Stream video codec cannot be carried over WebRTC',
      );
      final opening = harness.open();
      final refused = expectLater(
        opening,
        throwsA(
          isA<PlatformException>()
              .having((error) => error.code, 'code', 'whep_http_400')
              .having(
                (error) => error.message,
                'message',
                'Stream video codec cannot be carried over WebRTC',
              ),
        ),
      );
      await harness.offered();
      await refused;

      // A session the server never opened has nothing to end there.
      await harness.dispose();
      expect(harness.transport.deletions, isEmpty);
      expect(harness.peer.closed, isTrue);
      // The route cannot carry the stream, so the stream plays another way.
      expect(harness.runtime.cannotPlay, isTrue);
    },
  );

  test('a viewer that never connects times out', () async {
    final harness = _Harness(connectTimeout: const Duration(milliseconds: 50));
    final opening = harness.open();
    final timedOut = expectLater(
      opening,
      throwsA(
        isA<PlatformException>().having(
          (error) => error.code,
          'code',
          'whep_connect_timeout',
        ),
      ),
    );
    await harness.answered();
    harness.arrive(connect: false);
    harness.peer.state(RTCPeerConnectionState.RTCPeerConnectionStateConnecting);
    await timedOut;
    await harness.dispose();
    expect(harness.runtime.cannotPlay, isTrue);
  });

  test(
    'a connection that fails before it is established fails the session',
    () async {
      final harness = _Harness();
      final opening = harness.open();
      final failed = expectLater(
        opening,
        throwsA(
          isA<PlatformException>().having(
            (error) => error.code,
            'code',
            'whep_connection_failed',
          ),
        ),
      );
      await harness.answered();
      harness.peer.state(RTCPeerConnectionState.RTCPeerConnectionStateFailed);
      await failed;
      await harness.dispose();
      expect(harness.runtime.cannotPlay, isTrue);
    },
  );

  test('a connected session waits for the first frame of its video', () async {
    final harness = _Harness(firstFrameTimeout: const Duration(seconds: 5));
    final opening = harness.open();
    await harness.answered();
    harness.arrive(frame: false);
    harness.sink.sizes.add(Size.zero);
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(_eventOf(harness, VideoEventType.initialized), isNull);

    harness.sink.sizes.add(const Size(1920, 1080));
    await opening;
    expect(
      _eventOf(harness, VideoEventType.initialized)?.size,
      const Size(1920, 1080),
    );
    await harness.dispose();
  });

  test('a stream whose video never shows fails the session', () async {
    final harness = _Harness(
      firstFrameTimeout: const Duration(milliseconds: 50),
    );
    final opening = harness.open();
    final failed = expectLater(
      opening,
      throwsA(
        isA<PlatformException>().having(
          (error) => error.code,
          'code',
          'whep_connect_timeout',
        ),
      ),
    );
    await harness.answered();
    harness.arrive(frame: false);
    await failed;
    await harness.dispose();
  });

  test('a stream without video needs no frame to start', () async {
    final harness = await _playing(video: false);
    expect(_eventOf(harness, VideoEventType.initialized)?.size, Size.zero);
    expect(harness.sink.tracks, ['audio-track']);
    await harness.dispose();
  });

  test(
    'a browser that refuses to start the sound leaves the session paused',
    () async {
      final harness = _Harness();
      final opening = harness.open();
      await harness.answered();
      await harness.runtime.play();
      harness.sink.playError = PlatformException(code: 'NotAllowedError');
      harness.arrive();
      await opening;
      await harness.flush();

      expect(harness.sink.enabled, isFalse);
      expect(
        _eventOf(harness, VideoEventType.isPlayingStateUpdate)?.isPlaying,
        isFalse,
      );
      // The player's own attempt to play starts it.
      harness.sink.playError = null;
      await harness.runtime.play();
      await harness.flush();
      expect(harness.sink.enabled, isTrue);
      expect(
        _eventOf(harness, VideoEventType.isPlayingStateUpdate)?.isPlaying,
        isTrue,
      );
      await harness.dispose();
    },
  );

  test('a session the server ends completes its playback', () async {
    final harness = await _playing();
    // The server ended the session with the stream.
    harness.transport.deleteStatus = 404;

    // A viewer that loses its connection for a moment may get it back.
    harness.peer.state(
      RTCPeerConnectionState.RTCPeerConnectionStateDisconnected,
    );
    await harness.flush();
    expect(_eventOf(harness, VideoEventType.completed), isNull);

    harness.peer.state(RTCPeerConnectionState.RTCPeerConnectionStateFailed);
    await harness.flush();
    expect(
      harness.transport.deletions.single.toString(),
      endsWith('/whep/session-1'),
    );
    expect(_eventOf(harness, VideoEventType.completed), isNotNull);
    expect(
      _eventOf(harness, VideoEventType.isPlayingStateUpdate)?.isPlaying,
      isFalse,
    );
    expect(harness.errors, isEmpty);
    await harness.dispose();
    // A session that ended is over once, however its connection goes later.
    expect(harness.transport.deletions, hasLength(1));
  });

  test(
    'a connection a viewer loses fails the session to start it again',
    () async {
      final harness = await _playing();

      harness.peer.state(RTCPeerConnectionState.RTCPeerConnectionStateFailed);
      await harness.flush();

      // The session is still on the server: the way to it was lost.
      expect(harness.transport.deletions, hasLength(1));
      expect(harness.errors.single, isA<PlatformException>());
      expect(
        (harness.errors.single as PlatformException).code,
        'whep_connection_lost',
      );
      expect(_eventOf(harness, VideoEventType.completed), isNull);
      // The stream itself can still play over WebRTC.
      expect(harness.runtime.cannotPlay, isFalse);
      await harness.dispose();
    },
  );

  test(
    'a session the server cannot be asked about was lost on the way',
    () async {
      final harness = await _playing();
      harness.transport.deleteError = PlatformException(code: 'network');

      harness.peer.state(RTCPeerConnectionState.RTCPeerConnectionStateFailed);
      await harness.flush();

      expect(
        (harness.errors.single as PlatformException).code,
        'whep_connection_lost',
      );
      expect(_eventOf(harness, VideoEventType.completed), isNull);
      await harness.dispose();
    },
  );

  test('the session reports what it received', () async {
    final harness = await _playing();
    final stats = await harness.runtime.stats();
    expect(stats.videoBytes, 4096);
    expect(stats.videoPackets, 4);
    expect(stats.videoFrames, 12);
    expect(stats.audioBytes, 800);
    expect(stats.audioPackets, 2);
    await harness.dispose();
    // A session that ended received nothing more.
    expect((await harness.runtime.stats()).videoBytes, 0);
  });

  test('disposing a session ends it at the server', () async {
    final harness = await _playing();
    final events = harness.events.length;

    await harness.dispose();
    harness.peer.state(RTCPeerConnectionState.RTCPeerConnectionStateFailed);
    await harness.flush();

    expect(
      harness.transport.deletions.single.toString(),
      endsWith('/whep/session-1'),
    );
    expect(harness.peer.closed, isTrue);
    expect(harness.sink.disposed, isTrue);
    // A session nobody watches reports nothing anymore.
    expect(harness.events, hasLength(events));
  });

  test('a session disposed under its offer never takes the answer', () async {
    final harness = _Harness();
    harness.transport.postGate = Completer<void>();
    final opening = harness.open();
    final disposed = expectLater(
      opening,
      throwsA(
        isA<PlatformException>().having(
          (error) => error.code,
          'code',
          'whep_disposed',
        ),
      ),
    );
    await harness.offered();
    await harness.dispose();
    harness.transport.postGate!.complete();

    await disposed;
    expect(harness.peer.remoteAnswer, isNull);
    expect(harness.transport.deletions, isEmpty);
    expect(harness.peer.closed, isTrue);
  });

  test('the platform hands a WebRTC live stream to a WHEP runtime', () async {
    final media = <Media>[];
    final other = <Media>[];
    final platform = CancellableMediaKitVideoPlayer(
      runtimeFactory: (_) => _RecordingRuntime(other.add),
      whepRuntimeFactory: (_) => _RecordingRuntime(media.add),
    );

    final playerId = await platform.create(
      DataSource(
        sourceType: DataSourceType.network,
        uri: _endpoint,
        httpHeaders: const {
          'X-SyncTV-Internal-Media-Format': whepMediaFormat,
          'X-SyncTV-Internal-Media-Live': 'true',
          'X-SyncTV-Internal-Media-Ice-Servers':
              '[{"urls":"stun:stun.example:3478"}]',
          'Authorization': 'Bearer test',
        },
      ),
    );
    final otherId = await platform.create(
      DataSource(
        sourceType: DataSourceType.network,
        uri: 'https://invalid.example/live.flv',
        httpHeaders: const {syncTvVideoFormatHeader: 'flv'},
      ),
    );

    expect(media.single.extras, {
      'formatHint': 'whep',
      'isLive': 'true',
      whepIceServersExtra: [
        {'urls': 'stun:stun.example:3478'},
      ],
    });
    // The headers of the media are the ones of the signaling requests.
    expect(media.single.httpHeaders, const {'Authorization': 'Bearer test'});
    expect(other.single.extras?['formatHint'], 'flv');
    // A player of any other kind has no WebRTC session to ask.
    expect(CancellableMediaKitVideoPlayer.whepCannotPlay(otherId!), isFalse);
    expect(await CancellableMediaKitVideoPlayer.whepStatsFor(otherId), isNull);
    await platform.dispose(playerId!);
    await platform.dispose(otherId);
  });

  test(
    'the platform tells a WebRTC session that cannot carry its stream',
    () async {
      final harness = _Harness();
      harness.transport.reply = const WhepSignalingReply(statusCode: 400);
      final platform = CancellableMediaKitVideoPlayer(
        runtimeFactory: (_) => _RecordingRuntime((_) {}),
        whepRuntimeFactory: (_) => harness.runtime,
      );
      final previousPlatform = VideoPlayerPlatform.instance;
      addTearDown(() => VideoPlayerPlatform.instance = previousPlatform);
      VideoPlayerPlatform.instance = platform;

      final playerId = (await platform.create(
        DataSource(
          sourceType: DataSourceType.network,
          uri: _endpoint,
          httpHeaders: const {syncTvVideoFormatHeader: whepMediaFormat},
        ),
      ))!;
      expect(CancellableMediaKitVideoPlayer.whepCannotPlay(playerId), isFalse);
      while (!harness.runtime.cannotPlay) {
        await Future<void>.delayed(Duration.zero);
      }
      expect(CancellableMediaKitVideoPlayer.whepCannotPlay(playerId), isTrue);

      await platform.dispose(playerId);
      expect(CancellableMediaKitVideoPlayer.whepCannotPlay(playerId), isFalse);
      await harness.dispose();
    },
  );

  test(
    'ICE servers a server states in a broken way leave the viewer without',
    () async {
      final media = <Media>[];
      final platform = CancellableMediaKitVideoPlayer(
        whepRuntimeFactory: (_) => _RecordingRuntime(media.add),
      );

      final playerId = await platform.create(
        DataSource(
          sourceType: DataSourceType.network,
          uri: _endpoint,
          httpHeaders: const {
            syncTvVideoFormatHeader: whepMediaFormat,
            syncTvVideoIceServersHeader: '{not json',
          },
        ),
      );

      expect(media.single.extras, {'formatHint': 'whep'});
      await platform.dispose(playerId!);
    },
  );
}

class _RecordingRuntime implements VideoPlayerRuntime {
  _RecordingRuntime(this.onOpen);

  final void Function(Media media) onOpen;

  @override
  Future<void> open(Media media) async => onOpen(media);

  @override
  Stream<VideoEvent> get events => const Stream.empty();

  @override
  Future<void> dispose() async {}

  @override
  Future<void> play() async {}

  @override
  Future<void> pause() async {}

  @override
  Future<void> setLooping(bool looping) async {}

  @override
  Future<void> setVolume(double volume) async {}

  @override
  Future<void> seekTo(Duration position) async {}

  @override
  Future<void> setPlaybackSpeed(double speed) async {}

  @override
  Duration get position => Duration.zero;

  @override
  Widget buildView() => const SizedBox.shrink();

  @override
  void reportOpenError(Object error, StackTrace stackTrace) {}
}
