import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:synctv_app/contracts/live_playback_route.dart';
import 'package:synctv_app/contracts/playback_client_profile_native.dart';
import 'package:synctv_app/contracts/room_management_models.dart';
import 'package:synctv_app/contracts/synctv_models.dart';
import 'package:synctv_app/src/generated/proto/client.pb.dart' as client;
import 'package:synctv_app/src/generated/proto/client.pbenum.dart';
import 'package:synctv_app/src/generated/proto/source_config.pbenum.dart';

const _hlsUrl = '/api/playback-providers/room-1/live/media-1/hls?sig=1';
const _flvUrl = '/api/playback-providers/room-1/live/media-1/flv?sig=1';
const _whepUrl = '/api/playback-providers/room-1/live/media-1/whep';

/// A live stream the server offers over HLS, HTTP-FLV, and WebRTC.
client.Playback _livePlayback({
  String defaultMode = 'flv',
  bool withWebRtc = true,
  String generationId = 'gen-1',
  bool live = true,
}) => client.Playback(
  mediaId: 'media-1',
  roomId: 'room-1',
  name: 'Live',
  playbackKind: live
      ? PlaybackKind.PLAYBACK_KIND_LIVE
      : PlaybackKind.PLAYBACK_KIND_REGULAR,
  defaultMode: defaultMode,
  metadata: client.PlaybackMetadata(
    live: client.LivePlaybackMetadata(
      availability: LiveStreamAvailability.LIVE_STREAM_AVAILABILITY_LIVE,
      streamGenerationId: generationId,
    ),
  ),
  playbackInfos: [
    MapEntry(
      'hls',
      client.PlaybackInfo(
        medias: [
          client.PlaybackMedia(name: 'HLS', url: _hlsUrl, format: 'm3u8'),
        ],
      ),
    ),
    MapEntry(
      'flv',
      client.PlaybackInfo(
        medias: [
          client.PlaybackMedia(name: 'HTTP-FLV', url: _flvUrl, format: 'flv'),
        ],
      ),
    ),
    if (withWebRtc)
      MapEntry(
        'whep',
        client.PlaybackInfo(
          medias: [
            client.PlaybackMedia(
              name: 'WebRTC',
              url: _whepUrl,
              format: webRtcLiveFormat,
            ),
          ],
        ),
      ),
  ],
);

class _Clock {
  DateTime now = DateTime.utc(2026, 12, 14, 12);
}

SyncTvPlaybackModeOption _mode(String key, String format) =>
    SyncTvPlaybackModeOption(
      key: key,
      format: format,
      urls: [SyncTvPlaybackUrlOption(name: key, url: 'https://m.example/$key')],
    );

const _hls = SyncTvPlaybackModeOption(key: 'hls', format: 'm3u8');
const _flv = SyncTvPlaybackModeOption(key: 'flv', format: 'flv');
const _whep = SyncTvPlaybackModeOption(key: 'whep', format: webRtcLiveFormat);

void main() {
  group('initialPlaybackMode', () {
    test('a live stream whose viewer prefers WebRTC starts over it', () {
      expect(
        initialPlaybackMode(
          modes: const [_flv, _hls, _whep],
          defaultMode: 'flv',
          preferWebRtc: true,
        ).key,
        'whep',
      );
    });

    test('the route the server picked starts everything else', () {
      for (final preferWebRtc in [true, false]) {
        expect(
          initialPlaybackMode(
            modes: const [_flv, _hls],
            defaultMode: 'hls',
            preferWebRtc: preferWebRtc,
          ).key,
          'hls',
        );
      }
      expect(
        initialPlaybackMode(
          modes: const [_flv, _hls, _whep],
          defaultMode: 'flv',
        ).key,
        'flv',
      );
    });

    test('a route the server no longer offers falls back to the first', () {
      expect(
        initialPlaybackMode(modes: const [_hls, _whep], defaultMode: 'flv').key,
        'hls',
      );
    });
  });

  group('fallbackLiveMode', () {
    test('the route the server picked takes over when it is not WebRTC', () {
      expect(fallbackLiveMode(const [_flv, _hls, _whep], 'flv')?.key, 'flv');
      expect(fallbackLiveMode(const [_hls, _whep], 'hls')?.key, 'hls');
    });

    test('the first route that is not WebRTC takes over otherwise', () {
      expect(fallbackLiveMode(const [_whep, _hls, _flv], 'whep')?.key, 'hls');
      expect(fallbackLiveMode(const [_whep], 'whep'), isNull);
      expect(fallbackLiveMode(const [], ''), isNull);
    });

    test('a WebRTC route is told by its format, whatever its name', () {
      expect(isWebRtcLiveMode(_mode('low_latency', 'WHEP ')), isTrue);
      expect(isWebRtcLiveMode(_mode('whep', 'm3u8')), isFalse);
    });
  });

  group('InMemoryWebRtcLivePlaybackMemory', () {
    test('a stream WebRTC failed plays over another route for a while', () {
      final clock = _Clock();
      final memory = InMemoryWebRtcLivePlaybackMemory(
        ttl: const Duration(minutes: 10),
        now: () => clock.now,
      );
      expect(memory.failedRecently('room|media|gen-1'), isFalse);

      memory.rememberFailure('room|media|gen-1');
      expect(memory.failedRecently('room|media|gen-1'), isTrue);
      // Another stream is not affected.
      expect(memory.failedRecently('room|media|gen-2'), isFalse);

      clock.now = clock.now.add(const Duration(minutes: 9));
      expect(memory.failedRecently('room|media|gen-1'), isTrue);
      clock.now = clock.now.add(const Duration(minutes: 1));
      expect(memory.failedRecently('room|media|gen-1'), isFalse);
    });

    test('a stream WebRTC plays again is forgotten', () {
      final memory = InMemoryWebRtcLivePlaybackMemory();
      memory.rememberFailure('stream');
      memory.forget('stream');
      expect(memory.failedRecently('stream'), isFalse);
    });
  });

  group('RoomMediaEntry.fromPlaybackProto', () {
    test('a live stream starts over WebRTC when its viewer prefers it', () {
      final entry = RoomMediaEntry.fromPlaybackProto(
        _livePlayback(),
        preferWebRtcLive: true,
      );

      expect(entry.live, isTrue);
      expect(entry.selectedPlaybackMode, 'whep');
      expect(entry.type, webRtcLiveFormat);
      expect(entry.url, _whepUrl);
      // Every route stays on offer.
      expect(entry.playbackModes.map((mode) => mode.key), [
        'flv',
        'hls',
        'whep',
      ]);
      expect(entry.metadata['defaultMode'], 'flv');
      expect(isWebRtcLiveEntry(entry), isTrue);
    });

    test('a stream that is not live keeps the route the server picked', () {
      final entry = RoomMediaEntry.fromPlaybackProto(
        _livePlayback(live: false),
        preferWebRtcLive: true,
      );
      expect(entry.selectedPlaybackMode, 'flv');
    });

    test('a stream WebRTC failed recently starts over the default route', () {
      final memory = InMemoryWebRtcLivePlaybackMemory();
      memory.rememberFailure('room-1\u001fmedia-1\u001fgen-1');

      final entry = RoomMediaEntry.fromPlaybackProto(
        _livePlayback(),
        preferWebRtcLive: true,
        webRtcMemory: memory,
      );
      expect(entry.selectedPlaybackMode, 'flv');

      // The same stream running again, or not offered over WebRTC, is not
      // affected by what happened to another run of it.
      final again = RoomMediaEntry.fromPlaybackProto(
        _livePlayback(generationId: 'gen-2'),
        preferWebRtcLive: true,
        webRtcMemory: memory,
      );
      expect(again.selectedPlaybackMode, 'whep');
    });

    test('the failure of a stream follows the key of its run', () {
      final entry = RoomMediaEntry.fromPlaybackProto(
        _livePlayback(),
        preferWebRtcLive: true,
      );
      expect(livePlaybackKeyOf(entry), 'room-1\u001fmedia-1\u001fgen-1');
    });

    test('a WebRTC route reads as WebRTC in the route menus', () {
      final entry = RoomMediaEntry.fromPlaybackProto(
        _livePlayback(),
        preferWebRtcLive: true,
      );
      // Routes read the way HLS ones do: the mode, then the media.
      expect(entry.playbackChoiceLabel, 'WebRTC · WebRTC');
      expect(_mode('other', 'flv').label, 'other · FLV');
    });
  });

  group('webRtcIceServersHeader', () {
    test('the servers of the room travel with their credentials', () {
      expect(
        webRtcIceServersHeader(const [
          IceServerInfo(
            urls: ['stun:stun.example:3478'],
            username: '',
            credential: '',
          ),
          IceServerInfo(
            urls: ['turn:turn.example:3478', 'turns:turn.example:5349'],
            username: 'viewer',
            credential: 'secret',
          ),
        ]),
        '[{"urls":["stun:stun.example:3478"]},'
        '{"urls":["turn:turn.example:3478","turns:turn.example:5349"],'
        '"username":"viewer","credential":"secret"}]',
      );
      expect(webRtcIceServersHeader(const []), isNull);
    });
  });

  group('supportsWebRtcLivePlayback', () {
    tearDown(() => debugDefaultTargetPlatformOverride = null);

    test('Android and the desktop platforms play live streams over WebRTC', () {
      for (final platform in [
        TargetPlatform.android,
        TargetPlatform.macOS,
        TargetPlatform.windows,
        TargetPlatform.linux,
      ]) {
        debugDefaultTargetPlatformOverride = platform;
        expect(supportsWebRtcLivePlayback(), isTrue, reason: platform.name);
      }
    });

    test('iOS keeps its system player, which has no surface for WebRTC', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      expect(supportsWebRtcLivePlayback(), isFalse);
      final profile = buildPlaybackClientProfile();
      expect(
        profile.supportedLiveTransports,
        isNot(contains(PlaybackLiveTransport.PLAYBACK_LIVE_TRANSPORT_WHEP)),
      );
      expect(
        profile.mediaCapabilities.where(
          (capability) =>
              capability.transport ==
              PlaybackMediaTransport.PLAYBACK_MEDIA_TRANSPORT_WEB_RTC,
        ),
        isEmpty,
      );
    });

    test('a platform that plays over WebRTC states it to the server', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      final profile = buildPlaybackClientProfile();
      expect(
        profile.supportedLiveTransports,
        containsAll({
          PlaybackLiveTransport.PLAYBACK_LIVE_TRANSPORT_FLV,
          PlaybackLiveTransport.PLAYBACK_LIVE_TRANSPORT_HLS,
          PlaybackLiveTransport.PLAYBACK_LIVE_TRANSPORT_WHEP,
        }),
      );
      final webRtc = profile.mediaCapabilities.where(
        (capability) =>
            capability.transport ==
            PlaybackMediaTransport.PLAYBACK_MEDIA_TRANSPORT_WEB_RTC,
      );
      expect(webRtc, hasLength(1));
      expect(
        webRtc.single.pipeline,
        PlaybackMediaPipeline.PLAYBACK_MEDIA_PIPELINE_NATIVE,
      );
    });
  });
}
