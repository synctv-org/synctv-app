import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:synctv_app/core/presentation/motion_preference.dart';

Widget motionSetting({
  bool disableAnimations = false,
  bool reduceMotion = false,
}) {
  return MediaQuery(
    data: MediaQueryData(
      disableAnimations: disableAnimations,
      reduceMotion: reduceMotion,
    ),
    child: Builder(
      builder: (context) => Text('${prefersReducedMotion(context)}'),
    ),
  );
}

void main() {
  testWidgets('keeps motion when neither setting is on', (tester) async {
    await tester.pumpWidget(MaterialApp(home: motionSetting()));

    expect(find.text('false'), findsOneWidget);
  });

  testWidgets('skips motion when animations are disabled', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: motionSetting(disableAnimations: true)),
    );

    expect(find.text('true'), findsOneWidget);
  });

  testWidgets('skips motion when only reduce motion is on', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: motionSetting(reduceMotion: true)),
    );

    expect(find.text('true'), findsOneWidget);
  });
}
