@TestOn('browser')
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:synctv_app/contracts/playback_client_profile.dart';
import 'package:synctv_app/contracts/playback_client_profile_web.dart'
    show fitMediaCapabilities;
import 'package:synctv_app/src/generated/proto/client.pb.dart';

List<PlaybackMediaCapability> _reported(int count) => [
  for (var i = 0; i < count; i++)
    PlaybackMediaCapability(
      transport: PlaybackMediaTransport.PLAYBACK_MEDIA_TRANSPORT_DASH,
    ),
];

void main() {
  test('advertises only implemented browser delivery features', () {
    final profile = defaultPlaybackClientProfile();
    final transports = profile.mediaCapabilities
        .map((capability) => capability.transport)
        .toSet();

    expect(
      profile.environment,
      PlaybackClientEnvironment.PLAYBACK_CLIENT_ENVIRONMENT_WEB,
    );
    expect(profile.supportsCustomHttpHeaders, isFalse);
    expect(profile.supportsProviderProxy, isTrue);
    expect(supportsP2pMediaLoader(), isTrue);
    expect(
      profile.supportsInsecureHttpMedia,
      Uri.base.scheme.toLowerCase() == 'http',
    );
    expect(
      transports,
      contains(PlaybackMediaTransport.PLAYBACK_MEDIA_TRANSPORT_PROGRESSIVE),
    );
    if (transports.any(
      (transport) =>
          transport !=
          PlaybackMediaTransport.PLAYBACK_MEDIA_TRANSPORT_PROGRESSIVE,
    )) {
      expect(
        transports,
        containsAll({
          PlaybackMediaTransport.PLAYBACK_MEDIA_TRANSPORT_HLS,
          PlaybackMediaTransport.PLAYBACK_MEDIA_TRANSPORT_DASH,
          PlaybackMediaTransport.PLAYBACK_MEDIA_TRANSPORT_FLV,
          PlaybackMediaTransport.PLAYBACK_MEDIA_TRANSPORT_MPEG_TS,
        }),
      );
    }

    final dashCapabilities = profile.mediaCapabilities.where(
      (capability) =>
          capability.transport ==
          PlaybackMediaTransport.PLAYBACK_MEDIA_TRANSPORT_DASH,
    );
    final h264DashCodecs = dashCapabilities
        .where(
          (capability) =>
              capability.videoCodec ==
              PlaybackVideoCodec.PLAYBACK_VIDEO_CODEC_H264,
        )
        .map((capability) => capability.codecString.toLowerCase())
        .toSet();
    if (h264DashCodecs.isNotEmpty) {
      expect(h264DashCodecs, contains('avc1.64001f,mp4a.40.2'));
      expect(
        dashCapabilities.every(
          (capability) =>
              capability.container == PlaybackContainer.PLAYBACK_CONTAINER_MP4,
        ),
        isTrue,
      );
    }

    // The server rejects the whole observe message when the profile exceeds
    // its media_capabilities ceiling (synctv#530); whatever this browser
    // reports must stay within it.
    expect(profile.mediaCapabilities.length, lessThanOrEqualTo(64));
  });

  test(
    'plays live streams over WebRTC in a browser with a peer connection',
    () {
      expect(supportsWebRtcLivePlayback(), isTrue);

      final profile = defaultPlaybackClientProfile();
      expect(
        profile.supportedLiveTransports,
        contains(PlaybackLiveTransport.PLAYBACK_LIVE_TRANSPORT_WHEP),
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
    },
  );

  test('the WebRTC entry stays when a browser reports a wide matrix', () {
    final wide = fitMediaCapabilities(
      _reported(120),
      ceiling: 64,
      webRtcLive: true,
    );
    expect(wide, hasLength(64));
    expect(
      wide.take(63).map((capability) => capability.transport),
      everyElement(PlaybackMediaTransport.PLAYBACK_MEDIA_TRANSPORT_DASH),
    );
    expect(
      wide.last.transport,
      PlaybackMediaTransport.PLAYBACK_MEDIA_TRANSPORT_WEB_RTC,
    );

    final narrow = fitMediaCapabilities(
      _reported(40),
      ceiling: 64,
      webRtcLive: true,
    );
    expect(narrow, hasLength(41));
    expect(narrow.last.transport, wide.last.transport);
  });

  test('no WebRTC entry is added when the browser has no peer connection', () {
    final plain = fitMediaCapabilities(
      _reported(120),
      ceiling: 64,
      webRtcLive: false,
    );
    expect(plain, hasLength(64));
    expect(
      plain.map((capability) => capability.transport),
      everyElement(PlaybackMediaTransport.PLAYBACK_MEDIA_TRANSPORT_DASH),
    );
  });
}
