import 'dart:convert';

import 'package:synctv_app/contracts/room_management_models.dart';
import 'package:synctv_app/contracts/synctv_models.dart';

/// The format of a live stream a player receives over WebRTC.
const webRtcLiveFormat = 'whep';

/// How long a live stream WebRTC could not play starts over another route.
const webRtcLiveFailureTtl = Duration(minutes: 10);

bool _isWebRtc(String format) =>
    format.trim().toLowerCase() == webRtcLiveFormat;

/// Whether a playback route carries a live stream over WebRTC.
bool isWebRtcLiveMode(SyncTvPlaybackModeOption mode) => _isWebRtc(mode.format);

/// Whether the selected route of an entry carries its live stream over WebRTC.
bool isWebRtcLiveEntry(RoomMediaEntry entry) =>
    _isWebRtc(entry.selectedPlaybackUrlOption?.format ?? '');

/// The route of a live entry over WebRTC, if the server offers one.
SyncTvPlaybackModeOption? webRtcLiveMode(
  List<SyncTvPlaybackModeOption> modes,
) => modes.where(isWebRtcLiveMode).firstOrNull;

/// The route an entry starts on: the one the server picked, or WebRTC for a
/// live stream whose viewer prefers it and can play it.
SyncTvPlaybackModeOption initialPlaybackMode({
  required List<SyncTvPlaybackModeOption> modes,
  required String defaultMode,
  bool preferWebRtc = false,
}) {
  if (preferWebRtc) {
    final webRtc = webRtcLiveMode(modes);
    if (webRtc != null) return webRtc;
  }
  return modes.where((mode) => mode.key == defaultMode).firstOrNull ??
      (modes.isEmpty ? const SyncTvPlaybackModeOption(key: '') : modes.first);
}

/// The route a live stream takes when WebRTC cannot play it: the one the
/// server picked, or the first one that is not over WebRTC.
SyncTvPlaybackModeOption? fallbackLiveMode(
  List<SyncTvPlaybackModeOption> modes,
  String defaultMode,
) {
  for (final mode in modes) {
    if (mode.key == defaultMode && !isWebRtcLiveMode(mode)) return mode;
  }
  return modes.where((mode) => !isWebRtcLiveMode(mode)).firstOrNull;
}

/// The ICE servers a WebRTC live session may use, as the header the video
/// player passes on to its WebRTC runtime. `null` when there is none.
String? webRtcIceServersHeader(List<IceServerInfo> servers) {
  if (servers.isEmpty) return null;
  return jsonEncode([
    for (final server in servers)
      {
        'urls': server.urls,
        if (server.username.isNotEmpty) 'username': server.username,
        if (server.credential.isNotEmpty) 'credential': server.credential,
      },
  ]);
}

/// What tells one live stream from another for as long as it runs: its room,
/// its media, and the run of the stream itself. A stream that comes back runs
/// again, and WebRTC is tried for it again.
String livePlaybackKey({
  required String roomId,
  required String mediaId,
  required String streamGenerationId,
}) => '$roomId\u001f$mediaId\u001f$streamGenerationId';

/// The metadata key an entry carries the key of its live stream under.
const webRtcLiveKeyMetadata = 'webRtcLiveKey';

/// The key of the live stream an entry plays.
String livePlaybackKeyOf(RoomMediaEntry entry) {
  final key = entry.metadata[webRtcLiveKeyMetadata];
  if (key is String && key.isNotEmpty) return key;
  return livePlaybackKey(
    roomId: entry.roomId,
    mediaId: entry.playbackMediaId.isNotEmpty
        ? entry.playbackMediaId
        : entry.id,
    streamGenerationId: entry.liveStreamGenerationId,
  );
}

/// The live streams WebRTC could not play recently.
abstract interface class WebRtcLivePlaybackMemory {
  /// Whether WebRTC failed for the stream recently.
  bool failedRecently(String key);

  void rememberFailure(String key);

  void forget(String key);
}

final class InMemoryWebRtcLivePlaybackMemory
    implements WebRtcLivePlaybackMemory {
  InMemoryWebRtcLivePlaybackMemory({
    this.ttl = webRtcLiveFailureTtl,
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  final Duration ttl;
  final DateTime Function() _now;
  final Map<String, DateTime> _failures = {};

  @override
  bool failedRecently(String key) {
    final failedAt = _failures[key];
    if (failedAt == null) return false;
    if (_now().difference(failedAt) < ttl) return true;
    _failures.remove(key);
    return false;
  }

  @override
  void rememberFailure(String key) {
    _failures.removeWhere((_, failedAt) => _expired(failedAt));
    _failures[key] = _now();
  }

  @override
  void forget(String key) {
    _failures.remove(key);
  }

  bool _expired(DateTime failedAt) => _now().difference(failedAt) >= ttl;
}

/// The failures of this run of the app.
final WebRtcLivePlaybackMemory webRtcLivePlaybackMemory =
    InMemoryWebRtcLivePlaybackMemory();
