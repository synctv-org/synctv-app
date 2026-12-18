import 'dart:async';
import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/gestures.dart'
    show PointerScrollEvent, kSecondaryMouseButton;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:synctv_app/features/room/application/danmaku_stream_controller.dart';
import 'package:synctv_app/l10n/app_localizations.dart';
import 'package:synctv_app/features/room/presentation/widgets/custom_video_player.dart';
import 'package:synctv_app/features/room/domain/media_document_parsing.dart';
import 'package:synctv_app/features/room/presentation/widgets/playback_options_control.dart';
import 'package:synctv_app/features/room/application/player_volume_preferences_controller.dart';
import 'package:synctv_app/features/room/application/browser_autoplay_controller.dart';
import 'package:synctv_app/features/room/application/playback_overlay_preferences_controller.dart';
import 'package:synctv_app/features/media_p2p/application/p2p_media_preferences_controller.dart';
import 'package:synctv_app/features/media_p2p/domain/p2p_media_preferences.dart';
import 'package:synctv_app/features/room/application/danmaku_source.dart';
import 'package:synctv_app/features/room/application/subtitle_source.dart';
import 'package:synctv_app/features/room/application/subtitle_selection_controller.dart';
import 'package:synctv_app/contracts/synctv_models.dart';
import 'package:synctv_app/features/room/domain/playback_resource_localizer.dart';
import 'package:synctv_app/features/room/infrastructure/picture_in_picture_service.dart';
import 'package:synctv_app/features/room/domain/danmaku_model.dart';
import 'package:video_player/video_player.dart';
import 'package:synctv_app/features/room/presentation/widgets/danmaku_overlay.dart';

import '../../../../test_app.dart';

final class _EmptyDanmakuSource implements DanmakuSource {
  const _EmptyDanmakuSource();

  @override
  Future<String?> loadDocument(
    Uri uri, {
    Map<String, String> headers = const {},
  }) async => null;

  @override
  Stream<String> openEventStream(
    Uri uri, {
    Map<String, String> headers = const {},
  }) => const Stream.empty();
}

final class _EmptySubtitleSource implements SubtitleSource {
  const _EmptySubtitleSource();

  @override
  Future<Uint8List?> load(
    Uri uri, {
    Map<String, String> headers = const {},
  }) async => null;
}

final class _RecordingSubtitleSource implements SubtitleSource {
  final List<Uri> requests = [];
  final List<Map<String, String>> requestHeaders = [];

  @override
  Future<Uint8List?> load(
    Uri uri, {
    Map<String, String> headers = const {},
  }) async {
    requests.add(uri);
    requestHeaders.add(Map<String, String>.from(headers));
    return Uint8List.fromList(
      'WEBVTT\n\n00:00:00.000 --> 00:00:10.000\nSubtitle'.codeUnits,
    );
  }
}

final class _BilibiliJsonSubtitleSource implements SubtitleSource {
  const _BilibiliJsonSubtitleSource();

  @override
  Future<Uint8List?> load(
    Uri uri, {
    Map<String, String> headers = const {},
  }) async => Uint8List.fromList(
    '{"body":[{"from":1.0,"to":3.0,"content":"Bilibili subtitle"}]}'.codeUnits,
  );
}

final class _ControlledSubtitleSource implements SubtitleSource {
  final requests = <Uri>[];
  final documents = <Uri, Completer<Uint8List?>>{};

  @override
  Future<Uint8List?> load(Uri uri, {Map<String, String> headers = const {}}) {
    requests.add(uri);
    return documents.putIfAbsent(uri, Completer<Uint8List?>.new).future;
  }
}

final class _MemoryPlayerVolumeStore implements PlayerVolumePreferencesStore {
  PlayerVolumePreferenceValues values = const PlayerVolumePreferenceValues();

  @override
  Future<PlayerVolumePreferenceValues> load() async => values;

  @override
  Future<void> save(PlayerVolumePreferenceValues values) async {
    this.values = values;
  }
}

PlayerVolumePreferencesController _volumePreferences() =>
    PlayerVolumePreferencesController(store: _MemoryPlayerVolumeStore());

final class _MemoryP2pPreferencesStore implements P2pMediaPreferencesStore {
  P2pMediaPreferenceValues value = const P2pMediaPreferenceValues();

  @override
  Future<P2pMediaPreferenceValues> load() async => value;

  @override
  Future<void> save(P2pMediaPreferenceValues values) async {
    value = values;
  }
}

final class _MemoryOverlayPreferencesStore
    implements PlaybackOverlayPreferencesStore {
  PlaybackOverlayPreferenceValues value =
      const PlaybackOverlayPreferenceValues();

  @override
  Future<PlaybackOverlayPreferenceValues> load() async => value;

  @override
  Future<void> save(PlaybackOverlayPreferenceValues values) async {
    value = values;
  }
}

P2pMediaPreferencesController _p2pPreferences() =>
    P2pMediaPreferencesController(store: _MemoryP2pPreferencesStore());

PlaybackOverlayPreferencesController _overlayPreferences() =>
    PlaybackOverlayPreferencesController(
      store: _MemoryOverlayPreferencesStore(),
    );

class _RecordingVideoPlayerController extends VideoPlayerController {
  _RecordingVideoPlayerController(VideoPlayerValue initialValue)
    : super.networkUrl(Uri.parse('https://example.com/video.mp4')) {
    value = initialValue;
  }

  final List<Duration> seekPositions = [];
  var playCalls = 0;
  var pauseCalls = 0;
  Object? nextPlayError;
  final List<double> volumes = [];
  final List<double> playbackSpeeds = [];

  @override
  Future<void> seekTo(Duration position) async {
    seekPositions.add(position);
    value = value.copyWith(position: position, isCompleted: false);
  }

  @override
  Future<void> play() async {
    playCalls++;
    if (nextPlayError case final error?) {
      nextPlayError = null;
      throw error;
    }
    value = value.copyWith(isPlaying: true, isCompleted: false);
  }

  @override
  Future<void> pause() async {
    pauseCalls++;
    value = value.copyWith(isPlaying: false);
  }

  @override
  Future<void> setVolume(double volume) async {
    volumes.add(volume);
    value = value.copyWith(volume: volume);
  }

  @override
  Future<void> setPlaybackSpeed(double speed) async {
    playbackSpeeds.add(speed);
    value = value.copyWith(playbackSpeed: speed);
  }
}

/// Spawned isolates do not complete inside fake async; parse inline instead.
Future<R> parseInline<Q, R>(R Function(Q) callback, Q message) async =>
    callback(message);

/// Reads the controls layer's ignoring flag through a dynamic access; the
/// widget type is private to the player library.
bool _bottomBarVisible(WidgetTester tester) {
  final dynamic layer = tester.widget(
    find.byKey(const Key('playback_controls_layer')),
  );
  return !layer.ignoring;
}

void main() {
  setUp(() {
    documentParseRunner = parseInline;
  });

  testWidgets(
    'subtitle choices survive player replacement and stay resource scoped',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(1200, 700));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final selection = SubtitleSelectionController();
      addTearDown(selection.dispose);
      final source = _RecordingSubtitleSource();
      final controller = _RecordingVideoPlayerController(
        const VideoPlayerValue(
          duration: Duration(minutes: 1),
          position: Duration(seconds: 2),
          isInitialized: true,
          size: Size(1920, 1080),
        ),
      );
      addTearDown(controller.dispose);
      final volume = _volumePreferences();

      Future<void> mount(int generation, {String resource = 'first'}) async {
        await tester.pumpWidget(
          MaterialApp(
            builder: buildThemedTestApp,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: CustomVideoPlayer(
                key: ValueKey(generation),
                volumePreferences: volume,
                subtitleSource: source,
                subtitleSelection: selection,
                controller: controller,
                title: 'Video',
                playbackResourceIdentity: resource,
                interactionMode: VideoPlayerInteractionMode.desktop,
                subtitles: const {
                  'en': {
                    'name': 'English',
                    'url': 'https://example.test/en.vtt',
                  },
                  'fr': {
                    'name': 'French',
                    'url': 'https://example.test/fr.vtt',
                  },
                },
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
      }

      Future<void> choose(String label) async {
        await tester.tap(find.byKey(const Key('playback_subtitles_button')));
        await tester.pumpAndSettle();
        await tester.tap(find.text(label));
        await tester.pumpAndSettle();
      }

      await mount(0);

      expect(source.requests.last.path, '/en.vtt');
      await choose('French');
      expect(source.requests.last.path, '/fr.vtt');
      await mount(1);
      expect(source.requests.last.path, '/fr.vtt');
      expect(find.text('Subtitle'), findsOneWidget);
      await choose('Turn off subtitles');
      final requestCount = source.requests.length;
      await mount(2);
      expect(source.requests.length, requestCount);
      expect(find.text('Subtitle'), findsNothing);
      await mount(3, resource: 'second');
      expect(source.requests.last.path, '/en.vtt');
      expect(find.text('Subtitle'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  for (final brightness in Brightness.values) {
    testWidgets('player controls stay visible in ${brightness.name} theme', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(const Size(1200, 700));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final controller = _RecordingVideoPlayerController(
        const VideoPlayerValue(
          duration: Duration(minutes: 1),
          isInitialized: true,
          size: Size(1920, 1080),
        ),
      );
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          themeMode: brightness == Brightness.dark
              ? ThemeMode.dark
              : ThemeMode.light,
          builder: buildThemedTestApp,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SizedBox(
              width: 1000,
              height: 560,
              child: CustomVideoPlayer(
                volumePreferences: _volumePreferences(),
                subtitleSource: const _EmptySubtitleSource(),
                controller: controller,
                title: 'Video',
                interactionMode: VideoPlayerInteractionMode.desktop,
                subtitles: const {
                  'en': {'name': 'English'},
                },
                onSync: () {},
                onToggleFullScreen: () {},
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      for (final key in [
        const Key('desktop_volume_button'),
        const Key('playback_sync_button'),
        const Key('playback_subtitles_button'),
        const Key('playback_fullscreen_button'),
      ]) {
        final iconButton = tester.widget<IconButton>(
          find.descendant(
            of: find.byKey(key),
            matching: find.byType(IconButton),
          ),
        );
        expect(
          iconButton.style?.foregroundColor?.resolve(const {}),
          Colors.white,
        );
      }
    });
  }

  testWidgets('fullscreen changes orientation and restores system defaults', (
    tester,
  ) async {
    final calls = <MethodCall>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        calls.add(call);
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    final controller = _RecordingVideoPlayerController(
      const VideoPlayerValue(
        duration: Duration(minutes: 1),
        isInitialized: true,
      ),
    );
    addTearDown(controller.dispose);

    Widget player(bool fullscreen) => MaterialApp(
      builder: buildThemedTestApp,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: CustomVideoPlayer(
        key: const Key('player'),
        volumePreferences: _volumePreferences(),
        subtitleSource: const _EmptySubtitleSource(),
        controller: controller,
        title: 'Video',
        isFullScreen: fullscreen,
      ),
    );

    await tester.pumpWidget(player(false));
    calls.clear();
    await tester.pumpWidget(player(true));
    await tester.pump();

    expect(
      calls.where(
        (call) => call.method == 'SystemChrome.setPreferredOrientations',
      ),
      isNotEmpty,
    );
    expect(
      calls.any(
        (call) =>
            call.method == 'SystemChrome.setPreferredOrientations' &&
            (call.arguments as List).contains(
              'DeviceOrientation.landscapeLeft',
            ),
      ),
      isTrue,
    );

    calls.clear();
    await tester.pumpWidget(player(false));
    await tester.pump();
    expect(
      calls.any(
        (call) =>
            call.method == 'SystemChrome.setPreferredOrientations' &&
            (call.arguments as List).isEmpty,
      ),
      isTrue,
    );
  });

  test('picture-in-picture selects a supported platform backend', () {
    expect(
      pictureInPictureBackendForPlatform(TargetPlatform.android),
      PictureInPictureBackend.android,
    );
    expect(
      pictureInPictureBackendForPlatform(TargetPlatform.iOS),
      PictureInPictureBackend.unavailable,
    );
    for (final platform in [
      TargetPlatform.macOS,
      TargetPlatform.windows,
      TargetPlatform.linux,
    ]) {
      expect(
        pictureInPictureBackendForPlatform(platform),
        PictureInPictureBackend.desktopWindow,
      );
    }
    expect(
      pictureInPictureBackendForPlatform(TargetPlatform.android, isWeb: true),
      PictureInPictureBackend.web,
    );
  });

  test('mobile platforms use gesture-only player interaction', () {
    expect(
      videoPlayerInteractionModeForPlatform(TargetPlatform.android),
      VideoPlayerInteractionMode.mobile,
    );
    expect(
      videoPlayerInteractionModeForPlatform(TargetPlatform.iOS),
      VideoPlayerInteractionMode.mobile,
    );
  });

  test('desktop platforms use pointer player interaction', () {
    for (final platform in [
      TargetPlatform.macOS,
      TargetPlatform.windows,
      TargetPlatform.linux,
      TargetPlatform.fuchsia,
    ]) {
      expect(
        videoPlayerInteractionModeForPlatform(platform),
        VideoPlayerInteractionMode.desktop,
      );
    }
  });

  test('playback speed menu orders slower speeds toward the bottom', () {
    expect(playerPlaybackSpeedOptions, [2.0, 1.5, 1.25, 1.0, 0.75, 0.5]);
  });

  test('narrow playback controls retain only essential visible actions', () {
    final visibility = PlayerControlVisibility.forWidth(300, desktop: true);

    expect(visibility.showTime, isFalse);
    expect(visibility.showFullscreen, isTrue);
    expect(visibility.showVolume, isFalse);
    expect(visibility.showSync, isFalse);
    expect(visibility.showExtraControls, isFalse);
    expect(visibility.showSpeed, isFalse);
    expect(visibility.showVideoDanmaku, isFalse);
    expect(visibility.showChatDanmaku, isFalse);
    expect(visibility.showSubtitles, isFalse);
    expect(visibility.showPictureInPicture, isFalse);
    expect(visibility.showSettings, isFalse);
  });

  test('medium playback controls prioritize fullscreen volume and sync', () {
    final visibility = PlayerControlVisibility.forWidth(550, desktop: true);

    expect(visibility.showTime, isTrue);
    expect(visibility.showFullscreen, isTrue);
    expect(visibility.showVolume, isTrue);
    expect(visibility.showSync, isTrue);
    expect(visibility.showExtraControls, isFalse);
    expect(visibility.showSpeed, isFalse);
    expect(visibility.showSettings, isTrue);
  });

  test('wide playback controls expose all secondary actions', () {
    final visibility = PlayerControlVisibility.forWidth(1000, desktop: true);

    expect(visibility.showTime, isTrue);
    expect(visibility.showFullscreen, isTrue);
    expect(visibility.showVolume, isTrue);
    expect(visibility.showSync, isTrue);
    expect(visibility.showExtraControls, isTrue);
    expect(visibility.showSpeed, isTrue);
    expect(visibility.showVideoDanmaku, isTrue);
    expect(visibility.showChatDanmaku, isFalse);
    expect(visibility.showSubtitles, isTrue);
    expect(visibility.showPictureInPicture, isTrue);
    expect(visibility.showSendDanmaku, isTrue);
    expect(visibility.showSettings, isTrue);
  });

  test('subtitle text removes WebVTT inline timing and style tags', () {
    expect(
      sanitizeSubtitleText(
        'comes out of the box\noff<00:23:35.919><c> industry</c>'
        '<00:23:36.480><c> adoption</c>',
      ),
      'comes out of the box\noff industry adoption',
    );
  });

  test('subtitle labels prefer user-facing metadata over internal keys', () {
    expect(
      subtitleDisplayLabel('sub_0', {
        'name': 'English (auto-generated)',
        'language': 'en',
      }),
      'English (auto-generated)',
    );
    expect(
      subtitleDisplayLabel('sub_1', {'name': '', 'language': 'zh-Hans'}),
      'zh-Hans',
    );
    expect(subtitleDisplayLabel('sub_2', const {}), 'sub_2');
  });

  test('live playback position includes elapsed time without a duration', () {
    expect(
      playbackPositionLabel(
        isLive: true,
        position: const Duration(hours: 1, minutes: 2, seconds: 3),
        liveLabel: 'Live',
      ),
      'Live · 01:02:03',
    );
    expect(
      livePlaybackPosition(
        playerPosition: const Duration(seconds: 12),
        liveStartedAt: 1785919599,
        now: DateTime.fromMillisecondsSinceEpoch(
          1785937599 * 1000,
          isUtc: true,
        ),
      ),
      const Duration(hours: 5),
    );
    expect(
      livePlaybackPosition(
        playerPosition: const Duration(seconds: 12),
        liveStartedAt: null,
        now: DateTime.fromMillisecondsSinceEpoch(1785937599 * 1000),
      ),
      const Duration(seconds: 12),
    );
  });

  test('a live stream without a length counts the time it has played', () {
    const withLength = VideoPlayerValue(
      duration: Duration(hours: 1),
      position: Duration(seconds: 12),
      isInitialized: true,
      isPlaying: true,
    );
    const withoutLength = VideoPlayerValue(
      duration: Duration.zero,
      position: Duration.zero,
      isInitialized: true,
      isPlaying: true,
    );
    final clock = LivePlaybackClock();
    expect(
      livePlayerPosition(value: withoutLength, played: clock.elapsed),
      Duration.zero,
    );

    clock.update(isLive: true, isPlaying: true);
    // A stream with a length states the position of its engine.
    expect(
      livePlayerPosition(value: withLength, played: clock.elapsed),
      const Duration(seconds: 12),
    );
    // A paused stream and a stream that is not live stop the clock.
    clock.update(isLive: true, isPlaying: false);
    final paused = clock.elapsed;
    expect(paused, greaterThan(Duration.zero));
    clock.update(isLive: false, isPlaying: true);
    expect(clock.elapsed, paused);

    // Another stream starts from nothing.
    clock.reset();
    expect(clock.elapsed, Duration.zero);
  });

  test('completed VOD playback restarts within the EOF tolerance', () {
    final value = VideoPlayerValue(
      duration: const Duration(seconds: 30),
      position: const Duration(milliseconds: 29900),
      isInitialized: true,
    );

    expect(shouldRestartCompletedPlayback(value, isLive: false), isTrue);
    expect(shouldRestartCompletedPlayback(value, isLive: true), isFalse);
  });

  test('active VOD playback resumes from its current position', () {
    final value = VideoPlayerValue(
      duration: const Duration(seconds: 30),
      position: const Duration(seconds: 20),
      isInitialized: true,
    );

    expect(shouldRestartCompletedPlayback(value, isLive: false), isFalse);
  });

  test(
    'seek resumes an EOF-stopped player when room playback is active',
    () async {
      final controller = _RecordingVideoPlayerController(
        const VideoPlayerValue(
          duration: Duration(seconds: 30),
          position: Duration(seconds: 30),
          isInitialized: true,
          isCompleted: true,
        ),
      );

      await seekVideoPlayback(
        controller,
        position: const Duration(seconds: 10),
        expectedToBePlaying: true,
      );

      expect(controller.seekPositions, [const Duration(seconds: 10)]);
      expect(controller.playCalls, 1);
      expect(controller.pauseCalls, 0);
      expect(controller.value.isPlaying, isTrue);
    },
  );

  test(
    'seek keeps local playback paused when room playback is paused',
    () async {
      final controller = _RecordingVideoPlayerController(
        const VideoPlayerValue(
          duration: Duration(seconds: 30),
          position: Duration(seconds: 5),
          isInitialized: true,
          isPlaying: true,
        ),
      );

      await seekVideoPlayback(
        controller,
        position: const Duration(seconds: 10),
        expectedToBePlaying: false,
      );

      expect(controller.seekPositions, [const Duration(seconds: 10)]);
      expect(controller.playCalls, 0);
      expect(controller.pauseCalls, 1);
      expect(controller.value.isPlaying, isFalse);
    },
  );

  testWidgets('progress slider seeks and reports the same millisecond target', (
    tester,
  ) async {
    final controller = _RecordingVideoPlayerController(
      const VideoPlayerValue(
        duration: Duration(seconds: 100),
        position: Duration(seconds: 10),
        isInitialized: true,
        size: Size(1920, 1080),
      ),
    );
    addTearDown(controller.dispose);
    final reportedSeeks = <Duration>[];

    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SizedBox(
            width: 900,
            height: 500,
            child: CustomVideoPlayer(
              volumePreferences: _volumePreferences(),
              subtitleSource: const _EmptySubtitleSource(),
              controller: controller,
              title: 'Video',
              interactionMode: VideoPlayerInteractionMode.desktop,
              onUserSeek: reportedSeeks.add,
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    final slider = tester.widget<Slider>(
      find.descendant(
        of: find.byKey(const Key('playback_progress_slider')),
        matching: find.byType(Slider),
      ),
    );
    const targetMilliseconds = 73250.0;
    slider.onChangeStart!(targetMilliseconds);
    slider.onChanged!(targetMilliseconds);
    slider.onChangeEnd!(targetMilliseconds);
    await tester.pump();

    const target = Duration(milliseconds: 73250);
    expect(controller.seekPositions, [target]);
    expect(reportedSeeks, [target]);
  });

  testWidgets('live playback hides playback speed control', (tester) async {
    final controller = VideoPlayerController.networkUrl(
      Uri.parse('https://example.com/live.m3u8'),
    );
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SizedBox(
            width: 900,
            height: 500,
            child: CustomVideoPlayer(
              volumePreferences: _volumePreferences(),
              subtitleSource: const _EmptySubtitleSource(),
              controller: controller,
              title: 'Live',
              isLive: true,
              canControlPlayback: true,
            ),
          ),
        ),
      ),
    );

    expect(byAppTooltip('Playback speed'), findsNothing);
  });

  testWidgets('autoplay mute is visible and clears on player interaction', (
    tester,
  ) async {
    final volumePreferences = _volumePreferences();
    final autoplay = BrowserAutoplayController(
      volumePreferences: volumePreferences,
      enabled: true,
    );
    addTearDown(autoplay.dispose);
    final controller = _RecordingVideoPlayerController(
      const VideoPlayerValue(
        duration: Duration(minutes: 12),
        isInitialized: true,
        size: Size(1920, 1080),
        volume: 0.65,
      ),
    )..nextPlayError = PlatformException(code: 'NotAllowedError');
    addTearDown(controller.dispose);
    await autoplay.play(controller);

    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SizedBox(
            width: 900,
            height: 500,
            child: CustomVideoPlayer(
              volumePreferences: volumePreferences,
              browserAutoplay: autoplay,
              subtitleSource: const _EmptySubtitleSource(),
              controller: controller,
              title: 'Video',
              interactionMode: VideoPlayerInteractionMode.desktop,
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.byKey(const Key('playback_autoplay_unmute')), findsOneWidget);
    expect(controller.value.volume, 0);

    await tester.tapAt(tester.getCenter(find.byType(CustomVideoPlayer)));
    await tester.pump();

    expect(find.byKey(const Key('playback_autoplay_unmute')), findsNothing);
    expect(controller.value.volume, 0.65);
  });

  testWidgets('desktop secondary click opens playback context menu', (
    tester,
  ) async {
    final controller = _RecordingVideoPlayerController(
      const VideoPlayerValue(
        duration: Duration(minutes: 12),
        isInitialized: true,
        size: Size(1920, 1080),
      ),
    );
    addTearDown(controller.dispose);
    var loopEnabled = false;

    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SizedBox(
            width: 900,
            height: 500,
            child: CustomVideoPlayer(
              volumePreferences: _volumePreferences(),
              subtitleSource: const _EmptySubtitleSource(),
              controller: controller,
              title: 'Video',
              interactionMode: VideoPlayerInteractionMode.desktop,
              canChangePlayMode: true,
              onLoopPlaybackChanged: (enabled) async {
                loopEnabled = enabled;
                return true;
              },
              onShufflePlaybackChanged: (_) async => true,
              onReloadPlayback: () {},
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    Future<void> openMenu() async {
      final center = tester.getCenter(find.byType(CustomVideoPlayer));
      final mouse = await tester.createGesture(
        kind: PointerDeviceKind.mouse,
        buttons: kSecondaryMouseButton,
      );
      await mouse.addPointer(location: center);
      await mouse.down(center);
      await mouse.up();
      await mouse.removePointer();
      await tester.pumpAndSettle();
    }

    await openMenu();
    expect(find.text('Loop video'), findsOneWidget);
    expect(find.text('Shuffle playlist'), findsOneWidget);
    expect(find.text('Reload playback source'), findsOneWidget);
    expect(find.text('Copy debug information'), findsOneWidget);
    expect(find.text('Detailed playback statistics'), findsOneWidget);

    await tester.tap(find.text('Loop video'));
    await tester.pumpAndSettle();
    expect(loopEnabled, isTrue);

    await openMenu();
    await tester.tap(find.text('Detailed playback statistics'));
    await tester.pumpAndSettle();
    expect(
      find.byKey(const Key('playback_detailed_statistics')),
      findsOneWidget,
    );
    expect(
      tester
          .getRect(find.byKey(const Key('playback_detailed_statistics')))
          .bottom,
      lessThanOrEqualTo(
        tester.getRect(find.byKey(const Key('playback_progress_slider'))).top,
      ),
    );

    await tester.tap(
      find.byKey(const Key('close_playback_detailed_statistics')),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('playback_detailed_statistics')), findsNothing);
  });

  testWidgets('live playback context menu omits queue ordering actions', (
    tester,
  ) async {
    final controller = _RecordingVideoPlayerController(
      const VideoPlayerValue(
        duration: Duration.zero,
        isInitialized: true,
        size: Size(1920, 1080),
      ),
    );
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SizedBox(
            width: 900,
            height: 500,
            child: CustomVideoPlayer(
              volumePreferences: _volumePreferences(),
              subtitleSource: const _EmptySubtitleSource(),
              controller: controller,
              title: 'Live',
              isLive: true,
              interactionMode: VideoPlayerInteractionMode.desktop,
              canChangePlayMode: true,
              onLoopPlaybackChanged: (_) async => true,
              onShufflePlaybackChanged: (_) async => true,
              onSync: () {},
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    final center = tester.getCenter(find.byType(CustomVideoPlayer));
    final mouse = await tester.createGesture(
      kind: PointerDeviceKind.mouse,
      buttons: kSecondaryMouseButton,
    );
    await mouse.addPointer(location: center);
    await mouse.down(center);
    await mouse.up();
    await mouse.removePointer();
    await tester.pumpAndSettle();

    expect(find.text('Loop video'), findsNothing);
    expect(find.text('Shuffle playlist'), findsNothing);
    expect(find.text('Reload live stream'), findsOneWidget);
    expect(find.text('Copy debug information'), findsOneWidget);
  });

  testWidgets(
    'playback context menu hides play mode actions without permission',
    (tester) async {
      final controller = _RecordingVideoPlayerController(
        const VideoPlayerValue(
          duration: Duration(minutes: 12),
          isInitialized: true,
          size: Size(1920, 1080),
        ),
      );
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        MaterialApp(
          builder: buildThemedTestApp,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SizedBox(
              width: 900,
              height: 500,
              child: CustomVideoPlayer(
                volumePreferences: _volumePreferences(),
                subtitleSource: const _EmptySubtitleSource(),
                controller: controller,
                title: 'Video',
                interactionMode: VideoPlayerInteractionMode.desktop,
                canChangePlayMode: false,
                onLoopPlaybackChanged: (_) async => true,
                onShufflePlaybackChanged: (_) async => true,
                onReloadPlayback: () {},
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      final center = tester.getCenter(find.byType(CustomVideoPlayer));
      final mouse = await tester.createGesture(
        kind: PointerDeviceKind.mouse,
        buttons: kSecondaryMouseButton,
      );
      await mouse.addPointer(location: center);
      await mouse.down(center);
      await mouse.up();
      await mouse.removePointer();
      await tester.pumpAndSettle();

      expect(find.text('Loop video'), findsNothing);
      expect(find.text('Shuffle playlist'), findsNothing);
      expect(find.text('Reload playback source'), findsOneWidget);
      expect(find.text('Copy debug information'), findsOneWidget);
      expect(find.text('Detailed playback statistics'), findsOneWidget);
    },
  );

  testWidgets('desktop volume slider stays interactive while hovered', (
    tester,
  ) async {
    final controller = _RecordingVideoPlayerController(
      const VideoPlayerValue(
        duration: Duration(minutes: 1),
        isInitialized: true,
        volume: 0.5,
      ),
    );
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SizedBox(
            width: 900,
            height: 500,
            child: CustomVideoPlayer(
              volumePreferences: _volumePreferences(),
              subtitleSource: const _EmptySubtitleSource(),
              controller: controller,
              title: 'Video',
              interactionMode: VideoPlayerInteractionMode.desktop,
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(mouse.removePointer);
    await mouse.addPointer();
    await mouse.moveTo(
      tester.getCenter(find.byKey(const Key('desktop_volume_button'))),
    );
    await tester.pump();

    final slider = find.byKey(const Key('desktop_volume_slider'));
    expect(slider, findsOneWidget);
    expect(find.byType(Scrollbar), findsNothing);
    await mouse.moveTo(tester.getCenter(slider));
    await tester.pump(const Duration(seconds: 2));
    expect(slider, findsOneWidget);
    expect(find.byType(Scrollbar), findsNothing);

    await tester.tapAt(tester.getCenter(slider) - const Offset(0, 30));
    await tester.pump();

    expect(controller.volumes, isNotEmpty);
    expect(controller.value.volume, greaterThan(0.5));
    expect(tester.widget<Slider>(slider).value, greaterThan(0.5));
    expect(controller.seekPositions, isEmpty);

    final volumeBeforeDrag = controller.value.volume;
    await tester.drag(slider, const Offset(0, -24));
    await tester.pump();
    expect(controller.value.volume, isNot(closeTo(volumeBeforeDrag, 0.01)));
    expect(
      tester.widget<Slider>(slider).value,
      closeTo(controller.value.volume, 0.001),
    );

    await mouse.moveTo(const Offset(20, 20));
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pumpAndSettle();
    expect(slider, findsNothing);
  });

  testWidgets(
    'more actions open upward without moving the control bar and keep fullscreen last',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(1200, 700));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final controller = _RecordingVideoPlayerController(
        const VideoPlayerValue(
          duration: Duration(minutes: 1),
          isInitialized: true,
          size: Size(1920, 1080),
        ),
      );
      addTearDown(controller.dispose);
      var freeModeEnabled = false;
      final pictureInPictureActive = ValueNotifier(false);
      addTearDown(pictureInPictureActive.dispose);
      final pictureInPictureChanges = <bool>[];

      await tester.pumpWidget(
        MaterialApp(
          builder: buildThemedTestApp,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SizedBox(
              width: 300,
              height: 400,
              child: CustomVideoPlayer(
                volumePreferences: _volumePreferences(),
                subtitleSource: const _EmptySubtitleSource(),
                controller: controller,
                title: 'Video',
                interactionMode: VideoPlayerInteractionMode.desktop,
                onFreeModeChanged: (enabled) => freeModeEnabled = enabled,
                pictureInPictureActive: pictureInPictureActive,
                onPictureInPictureChanged: (active) {
                  pictureInPictureChanges.add(active);
                  pictureInPictureActive.value = active;
                },
                onToggleFullScreen: () {},
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      final overflow = find.byKey(const Key('playback_overflow_button'));
      final fullscreen = find.byKey(const Key('playback_fullscreen_button'));
      expect(overflow, findsOneWidget);
      expect(fullscreen, findsOneWidget);
      expect(
        tester.getRect(overflow).right,
        lessThanOrEqualTo(tester.getRect(fullscreen).left),
      );
      expect(
        tester
            .widget<Icon>(
              find.descendant(of: overflow, matching: find.byType(Icon)),
            )
            .icon,
        Icons.settings_rounded,
      );
      expect(find.byKey(const Key('free_mode_settings_button')), findsNothing);

      final progressTop = tester
          .getRect(find.byKey(const Key('playback_progress_slider')))
          .top;
      await tester.tap(overflow);
      await tester.pumpAndSettle();

      final menu = find.byKey(const Key('playback_overflow_controls'));
      expect(menu, findsOneWidget);
      expect(find.byKey(const Key('free_mode_toggle')), findsOneWidget);
      expect(tester.getRect(menu).bottom, lessThanOrEqualTo(progressTop));
      expect(
        tester.getRect(find.byKey(const Key('playback_progress_slider'))).top,
        progressTop,
      );

      final videoDanmakuRow = find.byKey(
        const ValueKey('playback_overflow_control_slot_2'),
      );
      final chatDanmakuRow = find.byKey(
        const ValueKey('playback_overflow_control_slot_3'),
      );
      final pictureInPictureRow = find.byKey(
        const ValueKey('playback_overflow_control_slot_4'),
      );
      Switch switchIn(Finder row) => tester.widget<Switch>(
        find.descendant(of: row, matching: find.byType(Switch)),
      );

      expect(find.text('Video danmaku'), findsOneWidget);
      expect(find.text('Chat danmaku'), findsOneWidget);
      expect(switchIn(videoDanmakuRow).value, isTrue);
      expect(switchIn(chatDanmakuRow).value, isTrue);
      expect(
        find.descendant(of: pictureInPictureRow, matching: find.byType(Switch)),
        findsOneWidget,
      );

      await tester.tap(find.byKey(const Key('free_mode_toggle')));
      await tester.pump();
      expect(freeModeEnabled, isTrue);

      await tester.tap(find.text('Video danmaku'));
      await tester.pump();
      expect(menu, findsOneWidget);
      expect(switchIn(videoDanmakuRow).value, isFalse);
      expect(switchIn(chatDanmakuRow).value, isTrue);

      await tester.tap(find.text('Picture in picture'));
      await tester.pumpAndSettle();
      expect(pictureInPictureChanges, [isTrue]);
      expect(menu, findsNothing);

      await tester.tap(overflow);
      await tester.pumpAndSettle();
      expect(switchIn(pictureInPictureRow).value, isTrue);
      await tester.tap(find.text('Picture in picture'));
      await tester.pumpAndSettle();
      expect(pictureInPictureChanges, [isTrue, isFalse]);
      expect(menu, findsNothing);
    },
  );

  testWidgets('more actions stack hidden controls into labeled rows', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1200, 700));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final controller = _RecordingVideoPlayerController(
      const VideoPlayerValue(
        duration: Duration(minutes: 1),
        isInitialized: true,
        size: Size(1920, 1080),
      ),
    );
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SizedBox(
            width: 300,
            height: 400,
            child: CustomVideoPlayer(
              volumePreferences: _volumePreferences(),
              subtitleSource: const _EmptySubtitleSource(),
              controller: controller,
              title: 'Video',
              interactionMode: VideoPlayerInteractionMode.desktop,
              onFreeModeChanged: (_) {},
              onPictureInPictureChanged: (_) {},
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.tap(find.byKey(const Key('playback_overflow_button')));
    await tester.pumpAndSettle();

    expect(find.text('Mute'), findsOneWidget);
    expect(find.text('Playback speed'), findsOneWidget);
    expect(find.text('Video danmaku'), findsOneWidget);
    expect(find.text('Chat danmaku'), findsOneWidget);
    expect(find.text('Picture in picture'), findsOneWidget);

    final rows = [
      for (var index = 0; index < 5; index++)
        tester.getRect(
          find.byKey(ValueKey('playback_overflow_control_slot_$index')),
        ),
    ];
    expect(rows.map((row) => row.left).toSet(), hasLength(1));
    expect(rows[2].height, 52);
    expect(rows[3].height, 52);
    expect(rows[4].height, 52);
    final iconLefts = [
      for (var index = 0; index < rows.length; index++)
        tester
            .getRect(
              find
                  .descendant(
                    of: find.byKey(
                      ValueKey('playback_overflow_control_slot_$index'),
                    ),
                    matching: find.byType(Icon),
                  )
                  .first,
            )
            .left,
    ];
    expect(iconLefts.toSet(), hasLength(1));
    for (var index = 1; index < rows.length; index++) {
      expect(rows[index].top, greaterThan(rows[index - 1].bottom));
    }

    await tester.tap(find.text('Playback speed'));
    await tester.pumpAndSettle();
    expect(find.byType(SimpleDialog), findsOneWidget);
    await tester.tap(find.text('1.50x'));
    await tester.pumpAndSettle();
    expect(controller.playbackSpeeds, [1.5]);
    expect(find.byType(SimpleDialog), findsNothing);

    await tester.tap(find.text('Playback speed'));
    await tester.pumpAndSettle();
    final selectedOption = find.ancestor(
      of: find.text('1.50x'),
      matching: find.byType(SimpleDialogOption),
    );
    expect(
      find.descendant(
        of: selectedOption,
        matching: find.byIcon(Icons.check_rounded),
      ),
      findsOneWidget,
    );
    await tester.tap(find.text('1x'));
    await tester.pumpAndSettle();
    expect(controller.playbackSpeeds, [1.5, 1.0]);
  });

  testWidgets('playback routes stay interactive in more actions', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1200, 700));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final controller = _RecordingVideoPlayerController(
      const VideoPlayerValue(
        duration: Duration(minutes: 1),
        isInitialized: true,
        size: Size(1920, 1080),
      ),
    );
    addTearDown(controller.dispose);
    SyncTvPlaybackModeOption? selectedMode;
    const modes = [
      SyncTvPlaybackModeOption(
        key: 'hls',
        urls: [
          SyncTvPlaybackUrlOption(
            name: 'HLS',
            url: 'https://example.test/live.m3u8',
            format: 'm3u8',
          ),
        ],
      ),
      SyncTvPlaybackModeOption(
        key: 'flv',
        urls: [
          SyncTvPlaybackUrlOption(
            name: 'FLV',
            url: 'https://example.test/live.flv',
            format: 'flv',
          ),
        ],
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SizedBox(
            width: 300,
            height: 400,
            child: CustomVideoPlayer(
              volumePreferences: _volumePreferences(),
              subtitleSource: const _EmptySubtitleSource(),
              controller: controller,
              title: 'Video',
              interactionMode: VideoPlayerInteractionMode.desktop,
              extraBottomControls: [
                PlayerExtraControl(
                  label: 'Playback route',
                  icon: Icons.route_rounded,
                  control: PlaybackRouteControl(
                    modes: modes,
                    selectedModeKey: 'hls',
                    selectedMediaIndex: 0,
                    tooltip: 'Playback route',
                    compact: true,
                    onMediaSelected: (mode, _) async => selectedMode = mode,
                  ),
                ),
                const PlayerExtraControl(
                  label: 'Video track',
                  icon: Icons.high_quality_rounded,
                  control: SizedBox.square(
                    key: Key('adaptive_video_track_stub'),
                    dimension: 40,
                  ),
                ),
                const PlayerExtraControl(
                  label: 'Audio track',
                  icon: Icons.audiotrack_rounded,
                  control: SizedBox.square(
                    key: Key('adaptive_audio_track_stub'),
                    dimension: 40,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(
      find.byKey(const Key('playback_route_button_compact')),
      findsNothing,
    );
    await tester.tap(find.byKey(const Key('playback_overflow_button')));
    await tester.pumpAndSettle();
    expect(find.text('Playback route'), findsOneWidget);
    expect(find.text('Video track'), findsOneWidget);
    expect(find.text('Audio track'), findsOneWidget);
    await tester.tap(find.byKey(const Key('playback_route_button_compact')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('playback_route_option_flv_0')));
    await tester.pumpAndSettle();

    expect(selectedMode?.key, 'flv');
    expect(tester.takeException(), isNull);
  });

  testWidgets('subtitle selection and subtitle style are separate controls', (
    tester,
  ) async {
    final controller = _RecordingVideoPlayerController(
      const VideoPlayerValue(
        duration: Duration(minutes: 1),
        isInitialized: true,
        size: Size(1920, 1080),
      ),
    );
    addTearDown(controller.dispose);
    final overlay = _overlayPreferences();

    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SizedBox(
            width: 300,
            height: 400,
            child: CustomVideoPlayer(
              volumePreferences: _volumePreferences(),
              overlayPreferences: overlay,
              subtitleSource: const _EmptySubtitleSource(),
              controller: controller,
              title: 'Video',
              interactionMode: VideoPlayerInteractionMode.desktop,
              subtitles: const {
                'en': {'name': 'English'},
              },
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.tap(find.byKey(const Key('playback_overflow_button')));
    await tester.pumpAndSettle();

    expect(find.text('Subtitles'), findsOneWidget);
    expect(find.text('Subtitle settings'), findsOneWidget);
    expect(find.text('Video danmaku settings'), findsNothing);
    expect(find.text('Chat danmaku settings'), findsNothing);

    await tester.tap(find.text('Subtitle settings'));
    await tester.pumpAndSettle();
    expect(find.text('Subtitle style'), findsOneWidget);
    expect(find.text('Video danmaku style'), findsNothing);
    expect(find.text('Chat danmaku style'), findsNothing);
  });

  testWidgets('danmaku settings expose independent controls', (tester) async {
    final controller = _RecordingVideoPlayerController(
      const VideoPlayerValue(
        duration: Duration(minutes: 1),
        isInitialized: true,
        size: Size(1920, 1080),
      ),
    );
    addTearDown(controller.dispose);
    final overlay = _overlayPreferences();
    final danmaku = DanmakuController(const _EmptyDanmakuSource())
      ..videoController = controller;
    addTearDown(danmaku.dispose);

    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SizedBox(
            width: 300,
            height: 400,
            child: CustomVideoPlayer(
              volumePreferences: _volumePreferences(),
              overlayPreferences: overlay,
              subtitleSource: const _EmptySubtitleSource(),
              controller: controller,
              title: 'Video',
              interactionMode: VideoPlayerInteractionMode.desktop,
              danmakuController: danmaku,
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.tap(find.byKey(const Key('playback_overflow_button')));
    await tester.pumpAndSettle();

    expect(find.text('Video danmaku settings'), findsOneWidget);
    expect(find.text('Chat danmaku settings'), findsOneWidget);
    await tester.tap(find.text('Video danmaku settings'));
    await tester.pumpAndSettle();
    expect(find.text('Video danmaku style'), findsOneWidget);
    expect(find.text('Chat danmaku style'), findsNothing);
    expect(find.text('Danmaku size'), findsOneWidget);
    expect(find.text('Danmaku opacity'), findsOneWidget);
    expect(find.text('Danmaku speed'), findsOneWidget);
    expect(find.text('Danmaku area'), findsOneWidget);
    expect(find.text('Massive danmaku'), findsOneWidget);
  });

  testWidgets('danmaku layers keep a stable shared item list', (tester) async {
    final controller = _RecordingVideoPlayerController(
      const VideoPlayerValue(
        duration: Duration(minutes: 1),
        isInitialized: true,
        size: Size(1920, 1080),
      ),
    );
    addTearDown(controller.dispose);
    final danmaku = DanmakuController(const _EmptyDanmakuSource())
      ..videoController = controller
      ..addItems(const [
        DanmakuItem(
          text: 'video comment',
          startTime: Duration.zero,
          endTime: Duration(seconds: 8),
          color: Colors.white,
        ),
        DanmakuItem(
          text: 'room chat',
          startTime: Duration.zero,
          endTime: Duration(seconds: 8),
          color: Colors.white,
          origin: DanmakuOrigin.chat,
        ),
      ]);
    addTearDown(danmaku.dispose);

    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: CustomVideoPlayer(
            volumePreferences: _volumePreferences(),
            overlayPreferences: _overlayPreferences(),
            subtitleSource: const _EmptySubtitleSource(),
            controller: controller,
            title: 'Video',
            interactionMode: VideoPlayerInteractionMode.desktop,
            danmakuController: danmaku,
          ),
        ),
      ),
    );
    await tester.pump();

    Iterable<DanmakuOverlay> layers() =>
        tester.widgetList<DanmakuOverlay>(find.byType(DanmakuOverlay));
    expect(layers().map((layer) => layer.origin), {
      DanmakuOrigin.video,
      DanmakuOrigin.chat,
    });
    expect(
      layers().every((layer) => identical(layer.danmakuList, danmaku.items)),
      isTrue,
    );

    controller.value = controller.value.copyWith(
      position: const Duration(seconds: 1),
    );
    await tester.pump();

    expect(
      layers().every((layer) => identical(layer.danmakuList, danmaku.items)),
      isTrue,
    );
  });

  testWidgets('P2P media toggle lives in more actions and persists changes', (
    tester,
  ) async {
    final controller = _RecordingVideoPlayerController(
      const VideoPlayerValue(
        duration: Duration(minutes: 1),
        isInitialized: true,
        size: Size(1920, 1080),
      ),
    );
    addTearDown(controller.dispose);
    final p2p = _p2pPreferences();

    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SizedBox(
            width: 300,
            height: 400,
            child: CustomVideoPlayer(
              volumePreferences: _volumePreferences(),
              subtitleSource: const _EmptySubtitleSource(),
              controller: controller,
              title: 'Video',
              interactionMode: VideoPlayerInteractionMode.desktop,
              p2pMediaPreferences: p2p,
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.byKey(const Key('playback_p2p_media_button')), findsNothing);
    await tester.tap(find.byKey(const Key('playback_overflow_button')));
    await tester.pumpAndSettle();

    final row = find.byKey(const ValueKey('playback_overflow_control_slot_4'));
    expect(find.text('P2P media delivery'), findsOneWidget);
    expect(
      find.descendant(of: row, matching: find.byType(Switch)),
      findsOneWidget,
    );
    expect(
      tester
          .widget<Switch>(
            find.descendant(of: row, matching: find.byType(Switch)),
          )
          .value,
      isFalse,
    );

    await tester.tap(find.text('P2P media delivery'));
    await tester.pumpAndSettle();
    expect(p2p.enabled, isTrue);
    expect(find.byKey(const Key('playback_overflow_controls')), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('P2P toggle closes more actions before the player is removed', (
    tester,
  ) async {
    final controller = _RecordingVideoPlayerController(
      const VideoPlayerValue(
        duration: Duration(minutes: 1),
        isInitialized: true,
        size: Size(1920, 1080),
      ),
    );
    addTearDown(controller.dispose);
    final p2p = _p2pPreferences();
    final showPlayer = ValueNotifier(true);
    p2p.addListener(() => showPlayer.value = false);
    addTearDown(showPlayer.dispose);

    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: ValueListenableBuilder<bool>(
            valueListenable: showPlayer,
            builder: (context, visible, _) => SizedBox(
              width: 300,
              height: 400,
              child: visible
                  ? CustomVideoPlayer(
                      volumePreferences: _volumePreferences(),
                      subtitleSource: const _EmptySubtitleSource(),
                      controller: controller,
                      title: 'Video',
                      interactionMode: VideoPlayerInteractionMode.desktop,
                      p2pMediaPreferences: p2p,
                    )
                  : const SizedBox.shrink(),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.tap(find.byKey(const Key('playback_overflow_button')));
    await tester.pumpAndSettle();

    await tester.tap(find.text('P2P media delivery'));
    await tester.pumpAndSettle();

    expect(p2p.enabled, isTrue);
    expect(find.byKey(const Key('playback_overflow_controls')), findsNothing);
    expect(find.byKey(const Key('playback_overflow_button')), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('playback route and more actions use shared control spacing', (
    tester,
  ) async {
    final controller = _RecordingVideoPlayerController(
      const VideoPlayerValue(
        duration: Duration(minutes: 1),
        isInitialized: true,
        size: Size(1920, 1080),
      ),
    );
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SizedBox(
            width: 680,
            height: 400,
            child: CustomVideoPlayer(
              volumePreferences: _volumePreferences(),
              subtitleSource: const _EmptySubtitleSource(),
              controller: controller,
              title: 'Video',
              interactionMode: VideoPlayerInteractionMode.desktop,
              extraBottomControls: const [
                PlayerExtraControl(
                  label: 'Playback route',
                  icon: Icons.route_rounded,
                  control: SizedBox.square(
                    key: Key('playback_route_stub'),
                    dimension: 40,
                    child: Icon(Icons.route_rounded),
                  ),
                ),
                PlayerExtraControl(
                  label: 'Video track',
                  icon: Icons.high_quality_rounded,
                  control: SizedBox.square(
                    key: Key('adaptive_video_track_stub'),
                    dimension: 40,
                    child: Icon(Icons.high_quality_rounded),
                  ),
                ),
                PlayerExtraControl(
                  label: 'Audio track',
                  icon: Icons.audiotrack_rounded,
                  control: SizedBox.square(
                    key: Key('adaptive_audio_track_stub'),
                    dimension: 40,
                    child: Icon(Icons.audiotrack_rounded),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    final route = tester.getRect(find.byKey(const Key('playback_route_stub')));
    final videoTrack = tester.getRect(
      find.byKey(const Key('adaptive_video_track_stub')),
    );
    final audioTrack = tester.getRect(
      find.byKey(const Key('adaptive_audio_track_stub')),
    );
    final moreActions = tester.getRect(
      find.byKey(const Key('playback_overflow_button')),
    );
    expect(videoTrack.left - route.right, closeTo(4, 0.01));
    expect(audioTrack.left - videoTrack.right, closeTo(4, 0.01));
    expect(moreActions.left - audioTrack.right, closeTo(4, 0.01));
    expect(tester.takeException(), isNull);
  });

  testWidgets('playback speed menu opens upward on desktop hover', (
    tester,
  ) async {
    final controller = _RecordingVideoPlayerController(
      const VideoPlayerValue(
        duration: Duration(minutes: 1),
        isInitialized: true,
        isPlaying: true,
        size: Size(1920, 1080),
      ),
    );
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SizedBox(
            width: 900,
            height: 500,
            child: CustomVideoPlayer(
              volumePreferences: _volumePreferences(),
              subtitleSource: const _EmptySubtitleSource(),
              controller: controller,
              title: 'Video',
              interactionMode: VideoPlayerInteractionMode.desktop,
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    final speed = byAppTooltip('Playback speed 1.00x');
    expect(speed, findsOneWidget);
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(mouse.removePointer);
    await mouse.addPointer();
    await mouse.moveTo(tester.getCenter(speed));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 120));

    final option = find.byKey(const ValueKey('playback_speed_option_2.0'));
    final menu = find.byKey(const Key('playback_speed_menu_hover_region'));
    expect(option, findsOneWidget);
    expect(menu, findsOneWidget);
    expect(tester.getRect(option).bottom, lessThan(tester.getRect(speed).top));
    expect(
      tester.getRect(menu).bottom,
      closeTo(tester.getRect(speed).top, 0.01),
    );

    await mouse.moveTo(
      Offset(tester.getCenter(menu).dx, tester.getRect(menu).bottom - 1),
    );
    await tester.pump(const Duration(milliseconds: 1200));
    expect(option, findsOneWidget);

    for (var second = 1; second <= 3; second++) {
      controller.value = controller.value.copyWith(
        position: Duration(seconds: second),
      );
      await tester.pump(const Duration(milliseconds: 16));
      expect(option, findsOneWidget);
    }

    await mouse.moveTo(const Offset(10, 10));
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pumpAndSettle();
    expect(option, findsNothing);

    await tester.tap(speed);
    await tester.pump();
    expect(option, findsOneWidget);
    await tester.tapAt(const Offset(10, 10));
    await tester.pump();
    expect(option, findsNothing);
  });

  testWidgets(
    'playback speed stays open while the pointer remains on the button',
    (tester) async {
      final controller = _RecordingVideoPlayerController(
        const VideoPlayerValue(
          duration: Duration(minutes: 1),
          isInitialized: true,
          size: Size(1920, 1080),
        ),
      );
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        MaterialApp(
          builder: buildThemedTestApp,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SizedBox(
              width: 900,
              height: 500,
              child: CustomVideoPlayer(
                volumePreferences: _volumePreferences(),
                subtitleSource: const _EmptySubtitleSource(),
                controller: controller,
                title: 'Video',
                interactionMode: VideoPlayerInteractionMode.desktop,
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      final speed = byAppTooltip('Playback speed 1.00x');
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(mouse.removePointer);
      await mouse.addPointer();
      final speedCenter = tester.getCenter(speed);
      await mouse.moveTo(speedCenter);
      await tester.pump(const Duration(milliseconds: 120));
      final option = find.byKey(const ValueKey('playback_speed_option_2.0'));
      expect(option, findsOneWidget);

      await mouse.moveTo(speedCenter);
      await tester.pump(const Duration(milliseconds: 350));
      await tester.pump(const Duration(milliseconds: 350));
      expect(option, findsOneWidget);

      await mouse.moveTo(const Offset(10, 10));
      await tester.pump(const Duration(milliseconds: 350));
      expect(option, findsNothing);
    },
  );

  testWidgets('volume stays open while the pointer remains on the button', (
    tester,
  ) async {
    final controller = _RecordingVideoPlayerController(
      const VideoPlayerValue(
        duration: Duration(minutes: 1),
        isInitialized: true,
        volume: 0.5,
      ),
    );
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SizedBox(
            width: 900,
            height: 500,
            child: CustomVideoPlayer(
              volumePreferences: _volumePreferences(),
              subtitleSource: const _EmptySubtitleSource(),
              controller: controller,
              title: 'Video',
              interactionMode: VideoPlayerInteractionMode.desktop,
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    final button = find.byKey(const Key('desktop_volume_button'));
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(mouse.removePointer);
    await mouse.addPointer();
    final buttonCenter = tester.getCenter(button);
    await mouse.moveTo(buttonCenter);
    await tester.pump();
    final slider = find.byKey(const Key('desktop_volume_slider'));
    expect(slider, findsOneWidget);

    await mouse.moveTo(buttonCenter);
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pump(const Duration(milliseconds: 350));
    expect(slider, findsOneWidget);

    await mouse.moveTo(const Offset(10, 10));
    await tester.pump(const Duration(milliseconds: 350));
    expect(slider, findsNothing);
  });

  testWidgets(
    'playback refresh keeps downloaded subtitles and source changes use the latest URL',
    (tester) async {
      final controller = _RecordingVideoPlayerController(
        const VideoPlayerValue(
          duration: Duration(minutes: 1),
          isInitialized: true,
        ),
      );
      final source = _RecordingSubtitleSource();
      addTearDown(controller.dispose);

      Widget player(
        String subtitleUrl, {
        String identity = 'media-1|direct|0',
      }) => MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SizedBox(
            width: 900,
            height: 500,
            child: CustomVideoPlayer(
              volumePreferences: _volumePreferences(),
              subtitleSource: source,
              controller: controller,
              title: 'Video',
              interactionMode: VideoPlayerInteractionMode.desktop,
              playbackResourceIdentity: identity,
              subtitles: {
                'sub_0': {'name': 'English', 'url': subtitleUrl},
              },
            ),
          ),
        ),
      );

      await tester.pumpWidget(player('https://example.com/old.vtt'));
      await tester.pump();
      expect(source.requests, [Uri.parse('https://example.com/old.vtt')]);

      await tester.pumpWidget(player('https://example.com/refreshed.vtt'));
      await tester.pump();
      expect(source.requests, [Uri.parse('https://example.com/old.vtt')]);

      await tester.pumpWidget(
        player(
          'https://example.com/refreshed.vtt',
          identity: 'media-1|proxy|0',
        ),
      );
      await tester.pump();

      expect(source.requests, [
        Uri.parse('https://example.com/old.vtt'),
        Uri.parse('https://example.com/refreshed.vtt'),
      ]);
    },
  );

  testWidgets('loaded subtitles render while paused without a player tick', (
    tester,
  ) async {
    final controller = _RecordingVideoPlayerController(
      const VideoPlayerValue(
        duration: Duration(minutes: 1),
        position: Duration(seconds: 2),
        isInitialized: true,
      ),
    );
    addTearDown(controller.dispose);
    final source = _ControlledSubtitleSource();
    final uri = Uri.parse('https://example.com/paused.vtt');
    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: CustomVideoPlayer(
            volumePreferences: _volumePreferences(),
            subtitleSource: source,
            controller: controller,
            title: 'Paused movie',
            interactionMode: VideoPlayerInteractionMode.desktop,
            subtitles: {
              'sub_0': {'name': 'English', 'url': uri.toString()},
            },
          ),
        ),
      ),
    );
    await tester.pump();
    source.documents[uri]!.complete(
      Uint8List.fromList(
        'WEBVTT\n\n00:00:01.000 --> 00:00:03.000\nPaused subtitle'.codeUnits,
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(controller.value.isPlaying, isFalse);
    expect(find.text('Paused subtitle'), findsOneWidget);
    controller.value = controller.value.copyWith(
      position: const Duration(seconds: 4),
    );
    await tester.pump();
    expect(find.text('Paused subtitle'), findsNothing);
  });

  testWidgets('renders Bilibili JSON subtitles', (tester) async {
    final controller = _RecordingVideoPlayerController(
      const VideoPlayerValue(
        duration: Duration(minutes: 1),
        isInitialized: true,
      ),
    );
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SizedBox(
            width: 900,
            height: 500,
            child: CustomVideoPlayer(
              volumePreferences: _volumePreferences(),
              subtitleSource: const _BilibiliJsonSubtitleSource(),
              controller: controller,
              title: 'Bilibili',
              interactionMode: VideoPlayerInteractionMode.desktop,
              subtitles: const {
                'sub_0': {
                  'name': 'Chinese',
                  'url': 'https://example.com/subtitle.json',
                  'format': 'json',
                },
              },
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    controller.value = controller.value.copyWith(
      position: const Duration(seconds: 2),
    );
    await tester.pump();

    expect(find.text('Bilibili subtitle'), findsOneWidget);
  });

  testWidgets(
    'subtitle localization uses its own delivery and only reloads for a new swarm',
    (tester) async {
      final controller = _RecordingVideoPlayerController(
        const VideoPlayerValue(
          duration: Duration(minutes: 1),
          isInitialized: true,
        ),
      );
      final source = _RecordingSubtitleSource();
      addTearDown(controller.dispose);
      final localized = Uri.parse('http://127.0.0.1:43123/root');
      final deliveries = <P2pResourceDelivery>[];

      Widget player({required String url, required String swarmId}) =>
          MaterialApp(
            builder: buildThemedTestApp,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: CustomVideoPlayer(
                volumePreferences: _volumePreferences(),
                subtitleSource: source,
                controller: controller,
                title: 'Video',
                playbackResourceIdentity: 'media-1|direct|0',
                subtitles: {
                  'sub_0': {
                    'name': 'English',
                    'url': url,
                    'headers': {'Authorization': 'Bearer origin'},
                    'p2pDelivery': P2pResourceDelivery(
                      swarmId: swarmId,
                      swarmTicket: 'ticket-$url',
                    ),
                  },
                },
                resolveSubtitleResource: (url, headers, delivery) async {
                  deliveries.add(delivery);
                  return LocalizedPlaybackResource(uri: localized);
                },
              ),
            ),
          );

      await tester.pumpWidget(
        player(url: 'https://origin.example/first.vtt', swarmId: 'sm3_first'),
      );
      await tester.pump();
      expect(source.requests, [localized]);
      expect(source.requestHeaders.single, isEmpty);
      expect(deliveries.single.swarmId, 'sm3_first');

      await tester.pumpWidget(
        player(
          url: 'https://origin.example/refreshed.vtt',
          swarmId: 'sm3_first',
        ),
      );
      await tester.pump();
      expect(source.requests, [localized]);

      await tester.pumpWidget(
        player(
          url: 'https://origin.example/replaced.vtt',
          swarmId: 'sm3_second',
        ),
      );
      await tester.pump();
      expect(source.requests, [localized, localized]);
      expect(deliveries.last.swarmId, 'sm3_second');
    },
  );

  testWidgets('subtitle without P2P delivery loads its origin directly', (
    tester,
  ) async {
    final controller = _RecordingVideoPlayerController(
      const VideoPlayerValue(
        duration: Duration(minutes: 1),
        isInitialized: true,
      ),
    );
    final source = _RecordingSubtitleSource();
    addTearDown(controller.dispose);
    var localizedCalls = 0;
    var p2pDeactivations = 0;
    final origin = Uri.parse('https://origin.example/subtitle.vtt');
    const originHeaders = {'Authorization': 'Bearer origin'};

    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: CustomVideoPlayer(
            volumePreferences: _volumePreferences(),
            subtitleSource: source,
            controller: controller,
            title: 'Video',
            playbackResourceIdentity: 'media-1|direct|0',
            subtitles: {
              'sub_0': {
                'name': 'English',
                'url': origin.toString(),
                'headers': originHeaders,
              },
            },
            resolveSubtitleResource: (url, headers, delivery) async {
              localizedCalls++;
              return LocalizedPlaybackResource(uri: Uri.parse(url));
            },
            onSubtitleP2pDeactivated: () => p2pDeactivations++,
          ),
        ),
      ),
    );
    await tester.pump();

    expect(localizedCalls, 0);
    expect(p2pDeactivations, 1);
    expect(source.requests, [origin]);
    expect(source.requestHeaders, [originHeaders]);
  });

  testWidgets(
    'playback refresh replaces an in-flight subtitle request with the latest URL',
    (tester) async {
      final controller = _RecordingVideoPlayerController(
        const VideoPlayerValue(
          duration: Duration(minutes: 1),
          isInitialized: true,
        ),
      );
      final source = _ControlledSubtitleSource();
      addTearDown(controller.dispose);

      Widget player(String subtitleUrl) => MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: CustomVideoPlayer(
            volumePreferences: _volumePreferences(),
            subtitleSource: source,
            controller: controller,
            title: 'Video',
            playbackResourceIdentity: 'media-1|direct|0',
            subtitles: {
              'sub_0': {'name': 'English', 'url': subtitleUrl},
            },
          ),
        ),
      );

      final oldUrl = Uri.parse('https://example.com/old.vtt');
      final latestUrl = Uri.parse('https://example.com/latest.vtt');
      await tester.pumpWidget(player(oldUrl.toString()));
      await tester.pump();
      await tester.pumpWidget(player(latestUrl.toString()));
      await tester.pump();

      expect(source.requests, [oldUrl, latestUrl]);
      source.documents[latestUrl]!.complete(
        Uint8List.fromList(
          'WEBVTT\n\n00:00:00.000 --> 00:00:10.000\nLatest'.codeUnits,
        ),
      );
      await tester.pump();
      source.documents[oldUrl]!.complete(
        Uint8List.fromList(
          'WEBVTT\n\n00:00:00.000 --> 00:00:10.000\nOld'.codeUnits,
        ),
      );
      await tester.pump();

      await tester.pumpWidget(player('https://example.com/newer-snapshot.vtt'));
      await tester.pump();
      expect(source.requests, [oldUrl, latestUrl]);
    },
  );

  testWidgets(
    'playback refresh retries a failed subtitle with the latest URL',
    (tester) async {
      final controller = _RecordingVideoPlayerController(
        const VideoPlayerValue(
          duration: Duration(minutes: 1),
          isInitialized: true,
        ),
      );
      final source = _ControlledSubtitleSource();
      addTearDown(controller.dispose);

      Widget player(String subtitleUrl) => MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: CustomVideoPlayer(
            volumePreferences: _volumePreferences(),
            subtitleSource: source,
            controller: controller,
            title: 'Video',
            playbackResourceIdentity: 'media-1|direct|0',
            subtitles: {
              'sub_0': {'name': 'English', 'url': subtitleUrl},
            },
          ),
        ),
      );

      final failedUrl = Uri.parse('https://example.com/failed.vtt');
      final latestUrl = Uri.parse('https://example.com/latest.vtt');
      await tester.pumpWidget(player(failedUrl.toString()));
      await tester.pump();
      source.documents[failedUrl]!.complete(null);
      await tester.pump();

      await tester.pumpWidget(player(latestUrl.toString()));
      await tester.pump();
      expect(source.requests, [failedUrl, latestUrl]);
    },
  );

  testWidgets('picture-in-picture control invokes its callback', (
    tester,
  ) async {
    var invocationCount = 0;
    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: PictureInPictureControl(
            tooltip: 'Picture in picture',
            onPressed: () => invocationCount++,
          ),
        ),
      ),
    );

    await tester.tap(find.byKey(const Key('picture_in_picture_button')));
    await tester.pump(const Duration(milliseconds: 200));

    expect(invocationCount, 1);
  });

  testWidgets('Escape exits fullscreen without entering it from the room', (
    tester,
  ) async {
    final controller = VideoPlayerController.networkUrl(
      Uri.parse('https://example.test/video.mp4'),
    );
    addTearDown(controller.dispose);
    var fullscreen = false;
    var toggles = 0;
    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: StatefulBuilder(
          builder: (context, setState) => Scaffold(
            body: CustomVideoPlayer(
              volumePreferences: _volumePreferences(),
              subtitleSource: const _EmptySubtitleSource(),
              controller: controller,
              title: 'Video',
              interactionMode: VideoPlayerInteractionMode.desktop,
              isFullScreen: fullscreen,
              onToggleFullScreen: () => setState(() {
                fullscreen = !fullscreen;
                toggles++;
              }),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    expect(toggles, 0);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyF);
    await tester.pump();
    expect(fullscreen, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pump();
    expect(fullscreen, isFalse);
    expect(toggles, 2);
  });

  testWidgets('desktop P shortcut enters picture-in-picture', (tester) async {
    final controller = VideoPlayerController.networkUrl(
      Uri.parse('https://example.com/video.mp4'),
    );
    var invocationCount = 0;
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: CustomVideoPlayer(
            volumePreferences: _volumePreferences(),
            subtitleSource: const _EmptySubtitleSource(),
            controller: controller,
            title: 'Video',
            interactionMode: VideoPlayerInteractionMode.desktop,
            onPictureInPictureChanged: (active) {
              expect(active, isTrue);
              invocationCount++;
            },
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.keyP);

    expect(invocationCount, 1);
  });

  testWidgets('picture-in-picture playback options switch source and quality', (
    tester,
  ) async {
    String? selected;
    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        home: Scaffold(
          body: Center(
            child: PictureInPicturePlaybackOptionsControl(
              tooltip: 'Playback route',
              icon: Icons.route_rounded,
              buttonKey: const Key('picture_in_picture_playback_route_toggle'),
              optionKeyPrefix: 'picture_in_picture_playback_route_option',
              choices: const [
                PictureInPicturePlaybackChoice(
                  value: 'direct|0',
                  groupLabel: 'Direct',
                  label: '360p',
                  selected: true,
                ),
                PictureInPicturePlaybackChoice(
                  value: 'direct|1',
                  groupLabel: 'Direct',
                  label: '1080p',
                  selected: false,
                ),
                PictureInPicturePlaybackChoice(
                  value: 'proxy|0',
                  groupLabel: 'Proxy',
                  label: '360p',
                  selected: false,
                ),
              ],
              onSelected: (value) => selected = value,
            ),
          ),
        ),
      ),
    );

    expect(find.text('Direct'), findsNothing);
    await tester.tap(
      find.byKey(const Key('picture_in_picture_playback_route_toggle')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Direct'), findsOneWidget);
    expect(find.text('Proxy'), findsOneWidget);
    await tester.tap(
      find.byKey(
        const ValueKey('picture_in_picture_playback_route_option_direct|1'),
      ),
    );
    await tester.pumpAndSettle();
    expect(selected, 'direct|1');
  });

  testWidgets('picture-in-picture exposes volume and playback speed controls', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 202));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final controller = _RecordingVideoPlayerController(
      const VideoPlayerValue(
        duration: Duration(minutes: 1),
        isInitialized: true,
        size: Size(1920, 1080),
        volume: 0.25,
      ),
    );
    final danmakuController = DanmakuController(const _EmptyDanmakuSource());
    double? selectedSpeed;
    addTearDown(controller.dispose);
    addTearDown(danmakuController.dispose);

    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: PictureInPicturePlaybackSurface(
          controller: controller,
          danmakuController: danmakuController,
          emptyState: const SizedBox.shrink(),
          canControlPlayback: true,
          onPlaybackSpeedChanged: (speed) => selectedSpeed = speed,
        ),
      ),
    );

    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: Offset.zero);
    await mouse.moveTo(
      tester.getCenter(find.byKey(const Key('picture_in_picture_surface'))),
    );
    await tester.pump();

    final volumeButton = find.byKey(
      const Key('picture_in_picture_volume_button'),
    );
    final speedButton = find.byKey(
      const Key('picture_in_picture_playback_speed_button'),
    );
    expect(volumeButton, findsOneWidget);
    expect(speedButton, findsOneWidget);

    await tester.tap(volumeButton);
    await tester.pumpAndSettle();
    final volumeSlider = find.byKey(
      const Key('picture_in_picture_volume_slider'),
    );
    expect(volumeSlider, findsOneWidget);
    await tester.tap(volumeSlider);
    await tester.pump();
    expect(controller.volumes, isNotEmpty);

    await tester.tapAt(const Offset(2, 2));
    await tester.pumpAndSettle();
    await mouse.moveTo(
      tester.getCenter(find.byKey(const Key('picture_in_picture_surface'))),
    );
    await tester.pump();
    await tester.tap(speedButton);
    await tester.pumpAndSettle();
    expect(
      find.byKey(const Key('picture_in_picture_speed_options_list')),
      findsOneWidget,
    );
    expect(find.byType(Scrollbar), findsNothing);
    await tester.tap(
      find.byKey(const ValueKey('picture_in_picture_speed_option_1.5')),
    );
    await tester.pumpAndSettle();

    expect(controller.playbackSpeeds, [1.5]);
    expect(selectedSpeed, 1.5);

    await mouse.moveTo(
      tester.getCenter(find.byKey(const Key('picture_in_picture_surface'))),
    );
    await tester.pump();
    await tester.tap(speedButton);
    await tester.pumpAndSettle();
    final speedList = find.byKey(
      const Key('picture_in_picture_speed_options_list'),
    );
    final speedListCenter = tester.getCenter(speedList);
    await tester.sendEventToBinding(
      PointerScrollEvent(
        position: speedListCenter,
        scrollDelta: const Offset(0, 100),
      ),
    );
    await tester.pump();
    expect(
      find.byKey(const ValueKey('picture_in_picture_speed_option_0.5')),
      findsOneWidget,
    );
  });

  testWidgets('picture-in-picture keeps an empty playback surface mounted', (
    tester,
  ) async {
    final danmakuController = DanmakuController(const _EmptyDanmakuSource());
    var exitCount = 0;
    var previousCount = 0;
    var nextCount = 0;
    var syncCount = 0;
    var dragCount = 0;
    addTearDown(danmakuController.dispose);
    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: PictureInPicturePlaybackSurface(
          controller: null,
          danmakuController: danmakuController,
          emptyState: const Text('Waiting for playback'),
          exitTooltip: 'Return to room',
          playbackOptionsControls: const [
            SizedBox(key: Key('test_playback_options')),
          ],
          diagnostics: const SizedBox(key: Key('test_playback_diagnostics')),
          onPrevious: () => previousCount++,
          onNext: () => nextCount++,
          onSync: () => syncCount++,
          onDragStart: () => dragCount++,
          onExit: () => exitCount++,
        ),
      ),
    );

    expect(find.byKey(const Key('picture_in_picture_surface')), findsOneWidget);
    expect(find.text('Waiting for playback'), findsOneWidget);
    expect(
      find.byKey(const Key('picture_in_picture_exit_button')),
      findsNothing,
    );
    expect(find.byKey(const Key('test_playback_options')), findsNothing);
    expect(find.byKey(const Key('test_playback_diagnostics')), findsNothing);
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: Offset.zero);
    await mouse.moveTo(
      tester.getCenter(find.byKey(const Key('picture_in_picture_surface'))),
    );
    await tester.pump();
    expect(
      find.byKey(const Key('picture_in_picture_exit_button')),
      findsOneWidget,
    );
    expect(find.byKey(const Key('test_playback_options')), findsOneWidget);
    expect(
      find.byKey(const Key('picture_in_picture_playback_options_button_0')),
      findsOneWidget,
    );
    expect(find.byKey(const Key('test_playback_diagnostics')), findsOneWidget);
    await tester.tap(
      find.byKey(const Key('picture_in_picture_previous_button')),
    );
    await tester.tap(find.byKey(const Key('picture_in_picture_next_button')));
    await tester.tap(find.byKey(const Key('picture_in_picture_sync_button')));
    expect(previousCount, 1);
    expect(nextCount, 1);
    expect(syncCount, 1);
    final surface = find.byKey(const Key('picture_in_picture_surface'));
    await tester.tap(surface);
    await tester.pump(const Duration(milliseconds: 50));
    await tester.dragFrom(tester.getCenter(surface), const Offset(20, 0));
    expect(dragCount, 1);
    expect(exitCount, 0);
    await tester.tap(find.byKey(const Key('picture_in_picture_exit_button')));
    expect(exitCount, 1);
    await tester.tap(surface);
    await tester.pump(const Duration(milliseconds: 50));
    await tester.tap(surface);
    await tester.pumpAndSettle();
    expect(exitCount, 2);
  });

  testWidgets('playback navigation invokes previous and next callbacks', (
    tester,
  ) async {
    var previousCount = 0;
    var nextCount = 0;
    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        home: Scaffold(
          body: PlaybackNavigationControls(
            previousTooltip: 'Previous video',
            nextTooltip: 'Next video',
            onPrevious: () => previousCount++,
            onNext: () => nextCount++,
            center: const SizedBox(
              key: Key('playback_center_control'),
              width: 40,
              height: 40,
            ),
          ),
        ),
      ),
    );

    expect(find.byKey(const Key('playback_previous_button')), findsOneWidget);
    expect(find.byKey(const Key('playback_next_button')), findsOneWidget);
    final previousCenter = tester.getCenter(
      find.byKey(const Key('playback_previous_button')),
    );
    final playbackCenter = tester.getCenter(
      find.byKey(const Key('playback_center_control')),
    );
    final nextCenter = tester.getCenter(
      find.byKey(const Key('playback_next_button')),
    );
    expect(previousCenter.dx, lessThan(playbackCenter.dx));
    expect(playbackCenter.dx, lessThan(nextCenter.dx));
    await tester.tap(find.byKey(const Key('playback_previous_button')));
    await tester.tap(find.byKey(const Key('playback_next_button')));
    await tester.pump(const Duration(milliseconds: 200));

    expect(previousCount, 1);
    expect(nextCount, 1);
  });

  testWidgets('playback navigation keeps disabled boundary buttons visible', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        builder: buildThemedTestApp,
        home: Scaffold(
          body: PlaybackNavigationControls(
            previousTooltip: 'Previous video',
            nextTooltip: 'Next video',
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.skip_previous_rounded), findsOneWidget);
    expect(find.byIcon(Icons.skip_next_rounded), findsOneWidget);
    expect(
      tester.getSize(find.byKey(const Key('playback_previous_button'))),
      const Size(40, 40),
    );
    expect(
      tester.getSize(find.byKey(const Key('playback_next_button'))),
      const Size(40, 40),
    );
  });

  testWidgets('web build shows separate web and true fullscreen buttons', (
    tester,
  ) async {
    final controller = _RecordingVideoPlayerController(
      const VideoPlayerValue(
        duration: Duration(minutes: 1),
        isInitialized: true,
      ),
    );
    addTearDown(controller.dispose);
    var surfaceFullScreenCalls = 0;
    var trueFullScreenCalls = 0;
    var toggleCalls = 0;

    Widget player({
      VoidCallback? onSurfaceFullScreen,
      VoidCallback? onTrueFullScreen,
    }) => MaterialApp(
      builder: buildThemedTestApp,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: CustomVideoPlayer(
          volumePreferences: _volumePreferences(),
          subtitleSource: const _EmptySubtitleSource(),
          controller: controller,
          title: 'Video',
          interactionMode: VideoPlayerInteractionMode.desktop,
          onToggleFullScreen: () => toggleCalls++,
          onSurfaceFullScreen: onSurfaceFullScreen,
          onTrueFullScreen: onTrueFullScreen,
        ),
      ),
    );

    // Surface fullscreen provided (web or desktop): both buttons render and
    // invoke their own callbacks.
    await tester.pumpWidget(
      player(
        onSurfaceFullScreen: () => surfaceFullScreenCalls++,
        onTrueFullScreen: () => trueFullScreenCalls++,
      ),
    );
    await tester.pump();
    await tester.tap(
      find.byKey(const Key('playback_surface_fullscreen_button')),
    );
    await tester.pump();
    expect(surfaceFullScreenCalls, 1);
    expect(trueFullScreenCalls, 0);
    await tester.tap(find.byKey(const Key('playback_fullscreen_button')));
    await tester.pump();
    expect(trueFullScreenCalls, 1);
    expect(toggleCalls, 0);

    // Without a true fullscreen callback the second button drives the toggle.
    toggleCalls = 0;
    trueFullScreenCalls = 0;
    await tester.pumpWidget(
      player(
        onSurfaceFullScreen: () => surfaceFullScreenCalls++,
        onTrueFullScreen: null,
      ),
    );
    await tester.pump();
    await tester.tap(find.byKey(const Key('playback_fullscreen_button')));
    await tester.pump();
    expect(toggleCalls, 1);
    expect(trueFullScreenCalls, 0);

    // No surface fullscreen (mobile): only the single fullscreen button,
    // falling back to the toggle callback.
    toggleCalls = 0;
    trueFullScreenCalls = 0;
    await tester.pumpWidget(player());
    await tester.pump();
    expect(
      find.byKey(const Key('playback_surface_fullscreen_button')),
      findsNothing,
    );
    expect(find.byKey(const Key('playback_fullscreen_button')), findsOneWidget);
    await tester.tap(find.byKey(const Key('playback_fullscreen_button')));
    await tester.pump();
    expect(
      toggleCalls,
      1,
      reason: 'native fallback drives the toggle callback',
    );
  });

  testWidgets('surface fullscreen button is absent while already fullscreen', (
    tester,
  ) async {
    final controller = _RecordingVideoPlayerController(
      const VideoPlayerValue(
        duration: Duration(minutes: 1),
        isInitialized: true,
      ),
    );
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: CustomVideoPlayer(
            volumePreferences: _volumePreferences(),
            subtitleSource: const _EmptySubtitleSource(),
            controller: controller,
            title: 'Video',
            isFullScreen: true,
            onToggleFullScreen: () {},
            onSurfaceFullScreen: () {},
          ),
        ),
      ),
    );
    await tester.pump();

    expect(
      find.byKey(const Key('playback_surface_fullscreen_button')),
      findsNothing,
    );
    expect(find.byKey(const Key('playback_fullscreen_button')), findsOneWidget);
  });

  testWidgets('desktop controls hide after mouse idles while playing', (
    tester,
  ) async {
    final controller = _RecordingVideoPlayerController(
      const VideoPlayerValue(
        duration: Duration(minutes: 1),
        isInitialized: true,
        isPlaying: true,
      ),
    );
    addTearDown(controller.dispose);

    await tester.binding.setSurfaceSize(const Size(1200, 700));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: CustomVideoPlayer(
            volumePreferences: _volumePreferences(),
            subtitleSource: const _EmptySubtitleSource(),
            controller: controller,
            title: 'Video',
            interactionMode: VideoPlayerInteractionMode.desktop,
            onToggleFullScreen: () {},
          ),
        ),
      ),
    );
    await tester.pump();

    final center = tester.getCenter(
      find.byKey(const Key('playback_controls_layer')),
    );
    final gesture = await tester.createGesture(
      kind: PointerDeviceKind.mouse,
      pointer: 8,
    );
    await gesture.addPointer(location: center);
    addTearDown(gesture.removePointer);
    await tester.pump();
    await gesture.moveTo(center + const Offset(1, 0));
    await tester.pump();
    expect(_bottomBarVisible(tester), isTrue, reason: 'hover shows controls');

    // Idle inside the player: the idle hide must still fire.
    await tester.pump(const Duration(seconds: 4));
    expect(
      _bottomBarVisible(tester),
      isFalse,
      reason: 'controls must hide after the mouse goes quiet',
    );

    // Moving again reveals them.
    await gesture.moveTo(center + const Offset(20, 0));
    await tester.pump();
    expect(
      _bottomBarVisible(tester),
      isTrue,
      reason: 'movement shows controls',
    );

    // Pausing stops the idle hide.
    await tester.pump(const Duration(seconds: 4));
    await gesture.moveTo(center - const Offset(20, 0));
    await tester.pump();
    controller.value = controller.value.copyWith(isPlaying: false);
    await tester.pump(const Duration(seconds: 4));
    expect(
      _bottomBarVisible(tester),
      isTrue,
      reason: 'paused playback keeps the controls visible',
    );
  });

  group('desktop keyboard and center controls drive playback', () {
    Widget mountPlayer(
      _RecordingVideoPlayerController controller, {
      PlayerVolumePreferencesController? volumePreferences,
      bool canControlPlayback = true,
      bool isLive = false,
      void Function(bool isPlaying)? onPlaybackStateChanged,
    }) {
      return MaterialApp(
        builder: buildThemedTestApp,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: CustomVideoPlayer(
            volumePreferences: volumePreferences ?? _volumePreferences(),
            subtitleSource: const _EmptySubtitleSource(),
            controller: controller,
            title: 'Video',
            interactionMode: VideoPlayerInteractionMode.desktop,
            canControlPlayback: canControlPlayback,
            isLive: isLive,
            onUserPlaybackStateChanged: onPlaybackStateChanged,
          ),
        ),
      );
    }

    /// Volume steps accumulate float noise (0.9 + 0.05); compare cents.
    List<double> centsOf(List<double> volumes) =>
        volumes.map((volume) => (volume * 100).roundToDouble() / 100).toList();

    /// The player restores the persisted volume on mount, so tests that
    /// assert volume changes must preset (and load) the store first.
    Future<PlayerVolumePreferencesController> presetVolume(
      WidgetTester tester, {
      double volume = 1,
      double lastAudibleVolume = 1,
    }) async {
      final store = _MemoryPlayerVolumeStore()
        ..values = PlayerVolumePreferenceValues(
          volume: volume,
          lastAudibleVolume: lastAudibleVolume,
        );
      final preferences = PlayerVolumePreferencesController(store: store);
      await preferences.load();
      return preferences;
    }

    testWidgets('space and K toggle playback and report to the host', (
      tester,
    ) async {
      final controller = _RecordingVideoPlayerController(
        const VideoPlayerValue(
          duration: Duration(minutes: 2),
          position: Duration(seconds: 30),
          isInitialized: true,
          size: Size(1920, 1080),
        ),
      );
      addTearDown(controller.dispose);
      final reported = <bool>[];

      await tester.pumpWidget(
        mountPlayer(controller, onPlaybackStateChanged: reported.add),
      );
      await tester.pump();

      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pumpAndSettle();
      expect(controller.playCalls, 1, reason: 'space resumes a paused player');
      expect(reported, [true]);

      await tester.sendKeyEvent(LogicalKeyboardKey.keyK);
      await tester.pumpAndSettle();
      expect(controller.pauseCalls, 1, reason: 'K pauses a playing player');
      expect(reported, [true, false]);
    });

    testWidgets('resuming from the end restarts the media from the start', (
      tester,
    ) async {
      final controller = _RecordingVideoPlayerController(
        const VideoPlayerValue(
          duration: Duration(minutes: 2),
          position: Duration(minutes: 2),
          isInitialized: true,
          size: Size(1920, 1080),
        ),
      );
      addTearDown(controller.dispose);

      await tester.pumpWidget(mountPlayer(controller));
      await tester.pump();

      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pumpAndSettle();

      expect(controller.seekPositions, [Duration.zero]);
      expect(controller.playCalls, 1);
    });

    testWidgets('arrow keys seek by five seconds and clamp to the media', (
      tester,
    ) async {
      final controller = _RecordingVideoPlayerController(
        const VideoPlayerValue(
          duration: Duration(seconds: 12),
          position: Duration(seconds: 7),
          isInitialized: true,
          size: Size(1920, 1080),
        ),
      );
      addTearDown(controller.dispose);

      await tester.pumpWidget(mountPlayer(controller));
      await tester.pump();

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pumpAndSettle();
      expect(controller.seekPositions, [
        const Duration(seconds: 12),
        const Duration(seconds: 7),
      ]);

      // Two more left arrows run into the start and clamp there.
      controller.value = controller.value.copyWith(
        position: const Duration(seconds: 1),
      );
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pumpAndSettle();
      expect(controller.seekPositions, hasLength(4));
      expect(controller.seekPositions.last, Duration.zero);
    });

    testWidgets('arrow keys adjust volume in steps and clamp to the range', (
      tester,
    ) async {
      final controller = _RecordingVideoPlayerController(
        const VideoPlayerValue(
          duration: Duration(minutes: 1),
          position: Duration(seconds: 10),
          volume: 0.9,
          isInitialized: true,
          size: Size(1920, 1080),
        ),
      );
      addTearDown(controller.dispose);
      final preferences = await presetVolume(tester, volume: 0.9);

      await tester.pumpWidget(
        mountPlayer(controller, volumePreferences: preferences),
      );
      await tester.pumpAndSettle();

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
      expect(centsOf(controller.volumes), [0.9, 0.95, 1.0]);

      for (var i = 0; i < 25; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
      }
      expect(centsOf(controller.volumes).last, 0.0);
    });

    testWidgets('M cycles between muted and the last audible volume', (
      tester,
    ) async {
      final controller = _RecordingVideoPlayerController(
        const VideoPlayerValue(
          duration: Duration(minutes: 1),
          position: Duration(seconds: 10),
          volume: 0.6,
          isInitialized: true,
          size: Size(1920, 1080),
        ),
      );
      addTearDown(controller.dispose);
      final preferences = await presetVolume(
        tester,
        volume: 0.6,
        lastAudibleVolume: 0.6,
      );

      await tester.pumpWidget(
        mountPlayer(controller, volumePreferences: preferences),
      );
      await tester.pumpAndSettle();

      await tester.sendKeyEvent(LogicalKeyboardKey.keyM);
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.keyM);
      await tester.pumpAndSettle();
      expect(centsOf(controller.volumes), [0.6, 0.0, 0.6]);

      // Pressing M from an externally silenced player restores the
      // remembered audible volume rather than the raw 1.0 default.
      controller.value = controller.value.copyWith(volume: 0.0);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.keyM);
      await tester.pumpAndSettle();
      expect(centsOf(controller.volumes).last, 0.6);
    });

    testWidgets(
      'playback keys stay inert without control permission or on live',
      (tester) async {
        final muted = _RecordingVideoPlayerController(
          const VideoPlayerValue(
            duration: Duration(minutes: 1),
            position: Duration(seconds: 10),
            volume: 0.5,
            isInitialized: true,
            size: Size(1920, 1080),
          ),
        );
        addTearDown(muted.dispose);
        final preferences = await presetVolume(tester, volume: 0.5);

        await tester.pumpWidget(
          mountPlayer(
            muted,
            canControlPlayback: false,
            volumePreferences: preferences,
          ),
        );
        await tester.pump();
        await tester.sendKeyEvent(LogicalKeyboardKey.space);
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
        await tester.pumpAndSettle();
        expect(muted.playCalls, 0);
        expect(muted.seekPositions, isEmpty);
        // Volume control needs no playback permission and still works.
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
        await tester.pumpAndSettle();
        expect(centsOf(muted.volumes), [0.5, 0.55]);

        final live = _RecordingVideoPlayerController(
          const VideoPlayerValue(
            duration: Duration(minutes: 1),
            position: Duration(seconds: 10),
            isInitialized: true,
            size: Size(1920, 1080),
          ),
        );
        addTearDown(live.dispose);
        await tester.pumpWidget(mountPlayer(live, isLive: true));
        await tester.pump();
        await tester.sendKeyEvent(LogicalKeyboardKey.keyK);
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
        await tester.pumpAndSettle();
        expect(live.playCalls, 0);
        expect(live.seekPositions, isEmpty);
      },
    );

    testWidgets('the center play-pause control toggles playback', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      final controller = _RecordingVideoPlayerController(
        const VideoPlayerValue(
          duration: Duration(minutes: 1),
          position: Duration(seconds: 10),
          isInitialized: true,
          size: Size(1920, 1080),
        ),
      );
      addTearDown(controller.dispose);

      await tester.pumpWidget(mountPlayer(controller));
      await tester.pump();

      final playButton = find.bySemanticsLabel('Play');
      expect(playButton, findsOneWidget);
      await tester.tap(playButton, warnIfMissed: false);
      await tester.pumpAndSettle();
      expect(controller.playCalls, 1);

      final pauseButton = find.bySemanticsLabel('Pause');
      expect(pauseButton, findsOneWidget);
      await tester.tap(pauseButton, warnIfMissed: false);
      await tester.pumpAndSettle();
      expect(controller.pauseCalls, 1);
      handle.dispose();
    });
  });
}
