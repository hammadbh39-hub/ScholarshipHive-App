import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scholarship_hive/main.dart';
import 'package:scholarship_hive/widgets/calling_agent_button.dart';

void main() {
  group('Vapi Calling Agent Environment Configuration Tests', () {
    testWidgets(
      'CallingAgentScreen handles missing VAPI env configuration safely without crashing',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          const MaterialApp(home: CallingAgentScreen()),
        );

        expect(find.text('AI Voice Assistant'), findsOneWidget);
        expect(find.text('Start Call'), findsOneWidget);

        await tester.tap(find.text('Start Call'));
        await tester.pump();

        expect(
          find.textContaining('Vapi configuration missing.'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'GlobalCallingButton shows missing configuration notice when VAPI env vars are unset',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(body: Center(child: GlobalCallingButton())),
          ),
        );

        await tester.tap(find.byType(GlobalCallingButton));
        await tester.pump();

        expect(
          find.textContaining('Vapi configuration missing.'),
          findsOneWidget,
        );
      },
    );
  });
}
