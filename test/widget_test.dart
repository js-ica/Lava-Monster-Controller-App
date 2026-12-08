// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:lava_monster_controller/main.dart';

void main() {
  testWidgets('App launches smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const AlphaBotApp());

    // Verify the splash appears, then advance past it to the controller.
    expect(find.text('ALPHA BOT'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Device connection'), findsOneWidget);
    expect(find.text('ROBOT_CONTROL'), findsOneWidget);
    expect(find.text('Bluetooth'), findsOneWidget);
    expect(find.text('DEMO MODE'), findsOneWidget);
    expect(find.text('NOT CONNECTED'), findsOneWidget);

    await tester.tap(find.text('SIMULATE CONNECTION'));
    await tester.pump();
    expect(find.text('CONNECTING'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 700));
    expect(find.text('CONNECTED'), findsOneWidget);

    await tester.ensureVisible(find.text('OPEN CONTROLLER'));
    await tester.pump();
    await tester.tap(find.text('OPEN CONTROLLER'));
    await tester.pumpAndSettle();
    expect(find.text('MOVEMENT'), findsOneWidget);
    expect(find.text('SERVO CONTROL'), findsOneWidget);
    expect(find.text('CONNECTIONS'), findsOneWidget);
    expect(find.text('LEFT ARM'), findsNothing);
    expect(find.text('RIGHT ARM'), findsNothing);
    expect(find.text('LEFT LEG'), findsNothing);
    expect(find.text('RIGHT LEG'), findsNothing);
    expect(find.text('UP'), findsNWidgets(2));
    expect(find.text('DOWN'), findsNWidgets(2));
    expect(
      tester.getCenter(find.text('MOVEMENT')).dx,
      lessThan(tester.getCenter(find.text('SERVO CONTROL')).dx),
    );

    await tester.tap(find.text('UP').first);
    await tester.pump();
    expect(find.text('FORWARD SELECTED'), findsOneWidget);
  });
}
