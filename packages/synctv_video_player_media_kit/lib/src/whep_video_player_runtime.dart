import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:http/http.dart' as http;
import 'package:media_kit/media_kit.dart';
import 'package:video_player_platform_interface/video_player_platform_interface.dart';

import 'video_player_runtime.dart';
import 'whep_media_sink.dart';
import 'whep_media_sink_native.dart'
    if (dart.library.js_interop) 'whep_media_sink_web.dart'
    as sink_platform;

/// The format of a live stream the player receives over WebRTC.
const whepMediaFormat = 'whep';

/// How long a session waits for its connection to the server.
const whepConnectTimeout = Duration(seconds: 10);

/// How long a connected session waits for the first frame of its video.
const whepFirstFrameTimeout = Duration(seconds: 6);

/// How long an offer waits for the candidates of the viewer before it goes
/// out. The candidates gathered after that trickle to the session resource.
const whepGatheringTimeout = Duration(seconds: 2);
const whepSignalingTimeout = Duration(seconds: 10);

/// How long candidates that arrive together are held for, to go out in one
/// request.
const whepCandidateBatchDelay = Duration(milliseconds: 50);

/// The key of the ICE servers of a WHEP media in the extras of the media: a
/// list of the maps a peer connection takes in its `iceServers`.
const whepIceServersExtra = 'iceServers';

/// The answer of the server to a signaling request.
class WhepSignalingReply {
  const WhepSignalingReply({
    required this.statusCode,
    this.body = '',
    this.location,
  });

  final int statusCode;
  final String body;

  /// Where the session resource lives, as the server stated it.
  final String? location;
}

/// The HTTP side of a WHEP session (RFC 9725).
abstract interface class WhepSignalingTransport {
  /// Offers to receive the stream of an endpoint. The server answers with 201.
  Future<WhepSignalingReply> post(
    Uri endpoint,
    Map<String, String> headers,
    String offer,
  );

  /// Adds the candidates a viewer gathers after its offer went out.
  Future<WhepSignalingReply> patch(
    Uri resource,
    Map<String, String> headers,
    String candidates,
  );

  /// Ends the session.
  Future<WhepSignalingReply> delete(Uri resource, Map<String, String> headers);
}

final class HttpWhepSignalingTransport implements WhepSignalingTransport {
  HttpWhepSignalingTransport({http.Client? client})
    : _client = client ?? http.Client();

  final http.Client _client;

  @override
  Future<WhepSignalingReply> post(
    Uri endpoint,
    Map<String, String> headers,
    String offer,
  ) => _send('POST', endpoint, headers, offer, 'application/sdp');

  @override
  Future<WhepSignalingReply> patch(
    Uri resource,
    Map<String, String> headers,
    String candidates,
  ) => _send(
    'PATCH',
    resource,
    headers,
    candidates,
    'application/trickle-ice-sdpfrag',
  );

  @override
  Future<WhepSignalingReply> delete(
    Uri resource,
    Map<String, String> headers,
  ) => _send('DELETE', resource, headers, null, null);

  Future<WhepSignalingReply> _send(
    String method,
    Uri uri,
    Map<String, String> headers,
    String? body,
    String? contentType,
  ) async {
    final request = http.Request(method, uri)..headers.addAll(headers);
    if (contentType != null) request.headers['content-type'] = contentType;
    if (body != null) request.body = body;
    final response = await _client.send(request).timeout(whepSignalingTimeout);
    final text = await response.stream.bytesToString().timeout(
      whepSignalingTimeout,
    );
    return WhepSignalingReply(
      statusCode: response.statusCode,
      body: text,
      location: response.headers['location'],
    );
  }
}

/// What the viewer of a WebRTC session received so far.
class WhepSessionStats {
  const WhepSessionStats({
    this.videoBytes = 0,
    this.videoPackets = 0,
    this.videoFrames = 0,
    this.audioBytes = 0,
    this.audioPackets = 0,
  });

  final int videoBytes;
  final int videoPackets;
  final int videoFrames;
  final int audioBytes;
  final int audioPackets;
}

/// Plays a live stream over WebRTC. The session offers to receive the stream
/// at the WHEP endpoint of the media, and shows what the server sends.
///
/// `createConnection`, `transport`, and `sink` exist so tests can drive a
/// session without WebRTC, a network, or a surface.
class WhepVideoPlayerRuntime implements VideoPlayerRuntime {
  WhepVideoPlayerRuntime(
    int _, {
    WhepSignalingTransport? transport,
    Future<RTCPeerConnection> Function(Map<String, dynamic> configuration)?
    createConnection,
    this._sink,
    this._prepareAudioSession,
    this.connectTimeout = whepConnectTimeout,
    this.firstFrameTimeout = whepFirstFrameTimeout,
    this.gatheringTimeout = whepGatheringTimeout,
  }) : _transport = transport ?? HttpWhepSignalingTransport(),
       _createConnection = createConnection ?? createPeerConnection {
    // A failure that arrives before the session waits for it must not go
    // unhandled.
    _connected.future.ignore();
  }

  final WhepSignalingTransport _transport;
  final Duration connectTimeout;
  final Duration firstFrameTimeout;
  final Duration gatheringTimeout;
  final Future<RTCPeerConnection> Function(Map<String, dynamic> configuration)
  _createConnection;
  final Future<void> Function()? _prepareAudioSession;
  final StreamController<VideoEvent> _events = StreamController<VideoEvent>();
  final List<StreamSubscription<Object?>> _subscriptions = [];
  final Stopwatch _clock = Stopwatch();
  final Set<String> _trackIds = {};
  final List<String> _candidates = [];
  final Completer<void> _connected = Completer<void>();
  final Completer<void> _gathered = Completer<void>();
  final Completer<void> _sized = Completer<void>();

  WhepMediaSink? _sink;
  RTCPeerConnection? _connection;
  Future<void> _attaching = Future<void>.value();
  Uri? _resource;
  Map<String, String> _headers = const {};
  Timer? _candidateBatch;
  StreamSubscription<Size>? _sizeSubscription;
  bool _gatheringComplete = false;
  bool _candidatesEnded = false;
  bool _sendingCandidates = false;
  bool _disposed = false;
  bool _connectedToServer = false;
  bool _cannotPlay = false;
  bool _hasVideo = false;
  bool _ended = false;
  bool _initialized = false;
  bool _playing = false;
  double _volume = 1;
  int _width = 0;
  int _height = 0;
  Future<void>? _disposeFuture;

  @override
  Stream<VideoEvent> get events => _events.stream;

  /// How long the stream has been playing since it was initialized.
  @override
  Duration get position => _clock.elapsed;

  /// Whether the session failed before its stream arrived. Trying the same
  /// route again would fail the same way, so the stream plays another way.
  bool get cannotPlay => _cannotPlay;

  @override
  Future<void> open(Media media) async {
    try {
      await _connect(media);
    } on Object {
      _cannotPlay = true;
      rethrow;
    }
  }

  Future<void> _connect(Media media) async {
    final endpoint = Uri.tryParse(media.uri);
    if (endpoint == null ||
        !(endpoint.scheme == 'http' || endpoint.scheme == 'https')) {
      throw PlatformException(
        code: 'whep_invalid_endpoint',
        message: 'A WHEP endpoint is an HTTP URL',
      );
    }
    await _prepareAudioSession?.call();
    _throwIfDisposed();
    final iceServers = media.extras?[whepIceServersExtra];
    final connection = await _createConnection({
      'iceServers': iceServers is List<Object?> ? iceServers : const [],
      'sdpSemantics': 'unified-plan',
    });
    if (_disposed) {
      await connection.close();
      _throwIfDisposed();
    }
    _connection = connection;
    _headers = Map.of(media.httpHeaders ?? const <String, String>{});
    _listen(connection);

    // A viewer only receives. Stating it keeps the platform from asking for
    // a microphone or a camera.
    final receiveOnly = RTCRtpTransceiverInit(
      direction: TransceiverDirection.RecvOnly,
    );
    await connection.addTransceiver(
      kind: RTCRtpMediaType.RTCRtpMediaTypeVideo,
      init: receiveOnly,
    );
    await connection.addTransceiver(
      kind: RTCRtpMediaType.RTCRtpMediaTypeAudio,
      init: receiveOnly,
    );
    _throwIfDisposed();
    await connection.createOffer().then(connection.setLocalDescription);
    // The candidates the viewer has by now go with the offer, which spares
    // the server a request; a slow gatherer trickles its candidates later.
    await Future.any<void>([
      _gathered.future,
      Future<void>.delayed(gatheringTimeout),
    ]);
    _throwIfDisposed();
    final offer = await connection.getLocalDescription();
    final sdp = offer?.sdp ?? '';
    if (sdp.isEmpty) {
      throw PlatformException(
        code: 'whep_no_offer',
        message: 'The viewer could not describe the stream it asks for',
      );
    }

    final answer = await _transport.post(endpoint, _headers, sdp);
    _throwIfDisposed();
    if (answer.statusCode != 201) {
      throw PlatformException(
        code: 'whep_http_${answer.statusCode}',
        message: answer.body,
      );
    }
    _resource = _resourceOf(endpoint, answer.location);
    await connection.setRemoteDescription(
      RTCSessionDescription(answer.body, 'answer'),
    );
    _throwIfDisposed();
    _scheduleCandidates();

    try {
      await _connected.future.timeout(connectTimeout);
      await _attaching;
      if (_hasVideo) await _sized.future.timeout(firstFrameTimeout);
    } on TimeoutException {
      throw PlatformException(
        code: 'whep_connect_timeout',
        message: 'The stream did not arrive over WebRTC in time',
      );
    }
    _throwIfDisposed();
    _initialized = true;
    _events.add(
      VideoEvent(
        eventType: VideoEventType.initialized,
        size: Size(_width.toDouble(), _height.toDouble()),
        duration: Duration.zero,
      ),
    );
    // A browser may refuse to start the sound before the user interacts with
    // the page. The viewer then starts paused, and the player's own attempt to
    // play asks for that interaction.
    try {
      await _applyPlaybackState();
    } on PlatformException catch (error) {
      if (error.code != 'NotAllowedError') rethrow;
    }
    _emitPlaying();
  }

  @override
  Future<void> play() async {
    _playing = true;
    await _applyPlaybackState();
    if (_initialized && !_ended) _emitPlaying();
  }

  @override
  Future<void> pause() async {
    _playing = false;
    await _applyPlaybackState();
    if (_initialized && !_ended) _emitPlaying();
  }

  @override
  Future<void> setLooping(bool looping) async {}

  @override
  Future<void> setVolume(double volume) async {
    _volume = volume;
    if (_initialized && !_ended) await _sink?.setVolume(volume);
  }

  @override
  Future<void> seekTo(Duration position) async {}

  @override
  Future<void> setPlaybackSpeed(double speed) async {}

  @override
  Widget buildView() {
    if (_disposed) throw StateError('Video player has been disposed');
    return _sink?.buildView() ?? const SizedBox.shrink();
  }

  /// What the session received so far. Nothing, before it connected.
  Future<WhepSessionStats> stats() async {
    final connection = _connection;
    if (connection == null || _disposed) return const WhepSessionStats();
    var videoBytes = 0, videoPackets = 0, videoFrames = 0;
    var audioBytes = 0, audioPackets = 0;
    for (final report in await connection.getStats()) {
      if (report.type != 'inbound-rtp') continue;
      int count(String name) => switch (report.values[name]) {
        final num value => value.toInt(),
        _ => 0,
      };
      if (report.values['kind'] == 'video') {
        videoBytes += count('bytesReceived');
        videoPackets += count('packetsReceived');
        videoFrames += count('framesDecoded');
      } else if (report.values['kind'] == 'audio') {
        audioBytes += count('bytesReceived');
        audioPackets += count('packetsReceived');
      }
    }
    return WhepSessionStats(
      videoBytes: videoBytes,
      videoPackets: videoPackets,
      videoFrames: videoFrames,
      audioBytes: audioBytes,
      audioPackets: audioPackets,
    );
  }

  @override
  void reportOpenError(Object error, StackTrace stackTrace) {
    if (_disposed || _events.isClosed) return;
    _events.addError(
      error is PlatformException
          ? error
          : PlatformException(code: 'open_failed', message: error.toString()),
      stackTrace,
    );
  }

  @override
  Future<void> dispose() => _disposeFuture ??= _disposeOnce();

  void _listen(RTCPeerConnection connection) {
    connection.onAddStream = (stream) {
      for (final track in stream.getTracks()) {
        _takeTrack(stream, track);
      }
    };
    connection.onTrack = (event) {
      // The stream a track belongs to carries the video to the surface.
      final stream = event.streams.firstOrNull;
      if (stream != null) _takeTrack(stream, event.track);
    };
    connection.onIceCandidate = (candidate) {
      final line = (candidate.candidate ?? '').trim();
      if (line.isEmpty) return;
      _candidates.add('a=$line');
      _scheduleCandidates();
    };
    connection.onIceGatheringState = (state) {
      if (state != RTCIceGatheringState.RTCIceGatheringStateComplete) return;
      _gatheringComplete = true;
      if (!_gathered.isCompleted) _gathered.complete();
      _scheduleCandidates();
    };
    connection.onConnectionState = _onConnectionState;
  }

  void _onConnectionState(RTCPeerConnectionState state) {
    if (_disposed) return;
    if (state == RTCPeerConnectionState.RTCPeerConnectionStateConnected) {
      _connectedToServer = true;
      if (!_connected.isCompleted) _connected.complete();
      return;
    }
    if (state != RTCPeerConnectionState.RTCPeerConnectionStateFailed &&
        state != RTCPeerConnectionState.RTCPeerConnectionStateClosed) {
      // A disconnected viewer may still recover.
      return;
    }
    if (!_connected.isCompleted) {
      _connected.completeError(
        PlatformException(
          code: 'whep_connection_failed',
          message: 'The WebRTC connection to the stream failed',
        ),
      );
    } else if (_connectedToServer) {
      // The server ended the session, or the connection was lost for good.
      unawaited(_endAfterConnectionLoss());
    }
  }

  /// Ends the playback the way its connection was lost. A session the server
  /// ended is over, and the stream with it. A session still on the server was
  /// lost on the way to it, and connecting again brings the stream back.
  Future<void> _endAfterConnectionLoss() async {
    if (_ended || _disposed) return;
    var endedByServer = false;
    final resource = _resource;
    if (resource != null) {
      // The session is over either way; telling the server ends it now.
      _resource = null;
      try {
        endedByServer =
            (await _transport.delete(resource, _headers)).statusCode == 404;
      } on Object {
        // The way to the server is down, which says the connection was lost.
      }
    }
    if (_disposed) return;
    if (endedByServer) {
      _end();
    } else {
      reportOpenError(
        PlatformException(
          code: 'whep_connection_lost',
          message: 'The WebRTC connection to the stream was lost',
        ),
        StackTrace.current,
      );
    }
  }

  void _takeTrack(MediaStream stream, MediaStreamTrack track) {
    final trackId = track.id;
    if (_disposed || trackId == null || !_trackIds.add(trackId)) return;
    if (track.kind == 'video') _hasVideo = true;
    final sink = _sink ??= sink_platform.createWhepMediaSink();
    _attaching = _attaching.then((_) => sink.addTrack(stream, track));
    if (track.kind == 'video' && _sizeSubscription == null) {
      final subscription = sink.videoSize.listen((size) {
        if (_width == size.width.toInt() && _height == size.height.toInt()) {
          return;
        }
        _width = size.width.toInt();
        _height = size.height.toInt();
        if (!_sized.isCompleted) _sized.complete();
      });
      _sizeSubscription = subscription;
      _subscriptions.add(subscription);
    }
  }

  void _scheduleCandidates() {
    if (_resource == null ||
        _candidateBatch != null ||
        _candidatesEnded ||
        _sendingCandidates) {
      return;
    }
    _candidateBatch = Timer(whepCandidateBatchDelay, _sendCandidates);
  }

  /// Sends the candidates that arrived since the last request. Requests go
  /// out one at a time, so that the server sees the candidates in order.
  Future<void> _sendCandidates() async {
    _candidateBatch = null;
    final resource = _resource;
    if (resource == null || _disposed || _sendingCandidates) return;
    // The request after the last candidate tells the server that none follows.
    final end = _gatheringComplete;
    if (_candidates.isEmpty && (!end || _candidatesEnded)) return;
    final lines = _candidates.join('\r\n');
    _candidates.clear();
    _candidatesEnded = end;
    _sendingCandidates = true;
    try {
      await _transport.patch(
        resource,
        _headers,
        '${lines.isEmpty ? '' : '$lines\r\n'}'
        '${end ? 'a=end-of-candidates\r\n' : ''}',
      );
    } on Object catch (error) {
      // A viewer that lost its candidates still connects with the ones the
      // server can reach.
      debugPrint('WHEP: candidates were not delivered: $error');
    } finally {
      _sendingCandidates = false;
    }
    if (!_disposed) _scheduleCandidates();
  }

  Future<void> _applyPlaybackState() async {
    final sink = _sink;
    if (sink == null || !_initialized || _ended) return;
    // The volume goes first: a browser lets a muted playback start before the
    // user interacts with the page, so the sound has to be off by then when
    // the player asked for silence.
    await sink.setVolume(_volume);
    if (_playing) {
      try {
        await sink.setEnabled(true);
        await sink.play();
        _clock.start();
      } on Object {
        _playing = false;
        _clock.stop();
        await sink.setEnabled(false);
        rethrow;
      }
    } else {
      _clock.stop();
      await sink.setEnabled(false);
    }
  }

  void _emitPlaying() {
    if (!_initialized || _disposed || _events.isClosed) return;
    _events.add(
      VideoEvent(
        eventType: VideoEventType.isPlayingStateUpdate,
        isPlaying: _playing,
      ),
    );
  }

  /// Ends the playback: the stream ended, or its connection was lost for good.
  void _end() {
    if (_ended) return;
    _ended = true;
    _playing = false;
    _clock.stop();
    if (_disposed || _events.isClosed) return;
    _events.add(
      VideoEvent(
        eventType: VideoEventType.isPlayingStateUpdate,
        isPlaying: false,
      ),
    );
    _events.add(VideoEvent(eventType: VideoEventType.completed));
  }

  /// The session resource: where the server says it is, or the endpoint.
  Uri _resourceOf(Uri endpoint, String? location) {
    if (location == null || location.isEmpty) return endpoint;
    final resource = endpoint.resolve(location);
    return resource.scheme == 'http' || resource.scheme == 'https'
        ? resource
        : endpoint;
  }

  Future<void> _disposeOnce() async {
    _disposed = true;
    _candidateBatch?.cancel();
    for (final subscription in _subscriptions) {
      await subscription.cancel();
    }
    _subscriptions.clear();
    if (_events.hasListener) {
      await _events.close();
    } else {
      _events.close();
    }
    final resource = _resource;
    final connection = _connection;
    // The server ends a session its viewer no longer has a connection to;
    // telling it spares the other viewers nothing, but frees the session now.
    if (resource != null) {
      try {
        await _transport
            .delete(resource, _headers)
            .timeout(const Duration(seconds: 3));
      } on Object {
        // The server ends the session on its own when the connection closes.
      }
    }
    await connection?.close();
    await _sink?.dispose();
  }

  void _throwIfDisposed() {
    if (_disposed) {
      throw PlatformException(
        code: 'whep_disposed',
        message: 'The session was ended before the stream arrived',
      );
    }
  }
}
