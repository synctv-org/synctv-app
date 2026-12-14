import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:synctv_video_player_media_kit/synctv_video_player_media_kit.dart';
import 'package:video_player/video_player.dart';
import 'package:video_player_platform_interface/video_player_platform_interface.dart';

/// The WHEP endpoint of a live stream a SyncTV server plays over WebRTC.
const _endpoint = String.fromEnvironment('SYNCTV_WHEP_TEST_ENDPOINT');

/// The access token of a user the room of the stream lets play it.
const _token = String.fromEnvironment('SYNCTV_WHEP_TEST_TOKEN');

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  SyncTvVideoPlayerMediaKit.ensureInitialized(
    android: true,
    iOS: true,
    macOS: true,
    windows: true,
    linux: true,
  );

  testWidgets('a live stream plays over WebRTC', (tester) async {
    final controller = VideoPlayerController.networkUrl(
      Uri.parse(_endpoint),
      httpHeaders: {
        'authorization': 'Bearer $_token',
        syncTvVideoFormatHeader: whepMediaFormat,
      },
    );
    addTearDown(controller.dispose);

    final initializing = controller.initialize();
    await tester.pumpWidget(
      MaterialApp(home: Center(child: VideoPlayer(controller))),
    );
    await tester.pump();
    await initializing.timeout(const Duration(seconds: 20));
    expect(controller.value.hasError, isFalse);
    expect(controller.value.isInitialized, isTrue);
    expect(controller.value.size.width, greaterThan(0));
    expect(controller.value.size.height, greaterThan(0));
    // A live stream has no length, and nothing starts before it is played.
    expect(controller.value.duration, Duration.zero);
    expect(controller.value.isPlaying, isFalse);

    await controller.play();
    await Future<void>.delayed(const Duration(seconds: 4));
    expect(controller.value.hasError, isFalse);
    expect(controller.value.isPlaying, isTrue);
    // A stream without a length keeps the position of the player at zero: the
    // player's own clock says how long the stream has been playing.
    expect(
      await VideoPlayerPlatform.instance.getPosition(
        // ignore: invalid_use_of_visible_for_testing_member
        controller.playerId,
      ),
      greaterThan(const Duration(seconds: 2)),
    );

    final stats = await CancellableMediaKitVideoPlayer.whepStatsFor(
      // ignore: invalid_use_of_visible_for_testing_member
      controller.playerId,
    );
    expect(stats, isNotNull);
    expect(stats!.videoFrames, greaterThan(0), reason: 'video decodes');
    expect(stats.audioPackets, greaterThan(0), reason: 'sound arrives');

    await controller.pause();
    expect(controller.value.isPlaying, isFalse);
  }, skip: _endpoint.isEmpty || _token.isEmpty);
}
