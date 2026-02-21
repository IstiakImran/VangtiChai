import 'package:flutter_test/flutter_test.dart';

import 'package:assignment_1/main.dart';

void main() {
  testWidgets('VangtiChai app launches and shows keypad', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const VangtiChaiApp());

    // Verify the app title and Taka label are present
    expect(find.text('VangtiChai'), findsOneWidget);
    expect(find.text('Taka: 0'), findsOneWidget);

    // Verify digit buttons exist
    for (int i = 1; i <= 9; i++) {
      expect(find.text('$i'), findsOneWidget);
    }

    // Verify CLEAR button exists
    expect(find.text('CLEAR'), findsOneWidget);
  });

  testWidgets('Tapping digits updates amount', (WidgetTester tester) async {
    await tester.pumpWidget(const VangtiChaiApp());

    // Tap 2, 3, 4 -> should show Taka: 234
    await tester.tap(find.text('2'));
    await tester.pump();
    expect(find.text('Taka: 2'), findsOneWidget);

    await tester.tap(find.text('3'));
    await tester.pump();
    expect(find.text('Taka: 23'), findsOneWidget);

    await tester.tap(find.text('4'));
    await tester.pump();
    expect(find.text('Taka: 234'), findsOneWidget);
  });

  testWidgets('CLEAR button resets amount', (WidgetTester tester) async {
    await tester.pumpWidget(const VangtiChaiApp());

    // Enter some digits
    await tester.tap(find.text('5'));
    await tester.pump();
    await tester.tap(find.text('7'));
    await tester.pump();
    expect(find.text('Taka: 57'), findsOneWidget);

    // Tap CLEAR
    await tester.tap(find.text('CLEAR'));
    await tester.pump();

    // Amount should be back to 0
    expect(find.text('Taka: 0'), findsOneWidget);
  });

  testWidgets('Change list shows denominations', (WidgetTester tester) async {
    await tester.pumpWidget(const VangtiChaiApp());

    // Denomination labels should be visible in portrait
    expect(find.text('500: 0'), findsOneWidget);
    expect(find.text('100: 0'), findsOneWidget);
    expect(find.text('50: 0'), findsOneWidget);
    expect(find.text('20: 0'), findsOneWidget);
  });

  testWidgets('Change list updates with entered amount', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const VangtiChaiApp());

    // Enter 688
    await tester.tap(find.text('6'));
    await tester.pump();
    await tester.tap(find.text('8'));
    await tester.pump();
    await tester.tap(find.text('8'));
    await tester.pump();
    expect(find.text('Taka: 688'), findsOneWidget);

    // 688 = 500*1 + 100*1 + 50*1 + 20*1 + 10*1 + 5*1 + 2*1 + 1*1
    expect(find.text('500: 1'), findsOneWidget);
    expect(find.text('100: 1'), findsOneWidget);
    expect(find.text('50: 1'), findsOneWidget);
    expect(find.text('20: 1'), findsOneWidget);
  });
}
