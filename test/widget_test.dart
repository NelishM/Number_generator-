// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:homework/app.dart';
import 'package:material_ui/material_ui.dart';

Future<void> tapNumber(
  WidgetTester tester, {
  required bool chooseGreater,
}) async {
  final Finder leftButton = find.byKey(const ValueKey('number-button-left'));
  final Finder rightButton = find.byKey(const ValueKey('number-button-right'));
  final int leftNumber = int.parse(
    tester
        .widget<Text>(
          find.descendant(of: leftButton, matching: find.byType(Text)),
        )
        .data!,
  );
  final int rightNumber = int.parse(
    tester
        .widget<Text>(
          find.descendant(of: rightButton, matching: find.byType(Text)),
        )
        .data!,
  );

  expect(leftNumber, inInclusiveRange(1, 100));
  expect(rightNumber, inInclusiveRange(1, 100));
  expect(leftNumber, isNot(rightNumber));

  final bool leftIsGreater = leftNumber > rightNumber;
  final Finder buttonToTap = leftIsGreater == chooseGreater
      ? leftButton
      : rightButton;
  await tester.tap(buttonToTap);
  await tester.pump();
}

void main() {
  testWidgets('game counts answers, ends after ten rounds, and restarts', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tapNumber(tester, chooseGreater: false);
    expect(find.text('Incorrect!'), findsOneWidget);
    expect(
      tester.widget<Text>(find.byKey(const ValueKey('incorrect-count'))).data,
      '1',
    );
    expect(find.text('1/10 rounds'), findsOneWidget);

    for (int round = 1; round < 10; round++) {
      await tapNumber(tester, chooseGreater: true);
    }

    expect(find.text('10/10 rounds'), findsOneWidget);
    expect(find.text('YOU WIN!'), findsOneWidget);
    expect(
      tester
          .widget<ElevatedButton>(
            find.byKey(const ValueKey('number-button-left')),
          )
          .onPressed,
      isNull,
    );

    await tester.ensureVisible(find.text('Restart'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Restart'));
    await tester.pump();
    expect(find.text('0/10 rounds'), findsOneWidget);
    expect(find.byKey(const ValueKey('final-result')), findsNothing);
    expect(
      tester.widget<Text>(find.byKey(const ValueKey('correct-count'))).data,
      '0',
    );
    expect(
      tester.widget<Text>(find.byKey(const ValueKey('incorrect-count'))).data,
      '0',
    );
  });

  testWidgets('player loses with fewer than seven correct answers', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    for (int round = 0; round < 6; round++) {
      await tapNumber(tester, chooseGreater: true);
    }
    for (int round = 6; round < 10; round++) {
      await tapNumber(tester, chooseGreater: false);
    }

    expect(find.text('YOU LOSE!'), findsOneWidget);
    expect(
      tester.widget<Text>(find.byKey(const ValueKey('correct-count'))).data,
      '6',
    );
    expect(
      tester.widget<Text>(find.byKey(const ValueKey('incorrect-count'))).data,
      '4',
    );
  });
}
