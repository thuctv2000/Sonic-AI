// This is a basic Flutter widget test.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:records_app/core/theme/app_colors.dart';
import 'package:records_app/presentation/widgets/common/primary_button.dart';
import 'package:records_app/presentation/widgets/waveform/waveform_widget.dart';

void main() {
  testWidgets('PrimaryButton widget test', (WidgetTester tester) async {
    bool pressed = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PrimaryButton(
            text: 'Test Button',
            onPressed: () {
              pressed = true;
            },
          ),
        ),
      ),
    );

    // Verify button is shown
    expect(find.text('Test Button'), findsOneWidget);

    // Tap the button
    await tester.tap(find.byType(PrimaryButton));
    await tester.pump();

    // Verify button was pressed
    expect(pressed, true);
  });

  testWidgets('WaveformWidget renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: WaveformWidget(
            isAnimating: false,
            barCount: 10,
            maxHeight: 100,
          ),
        ),
      ),
    );

    // Verify waveform widget is rendered
    expect(find.byType(WaveformWidget), findsOneWidget);
  });

  test('AppColors are defined correctly', () {
    expect(AppColors.primary, const Color(0xFF4913EC));
    expect(AppColors.backgroundDark, const Color(0xFF151022));
    expect(AppColors.cyan, const Color(0xFF22D3EE));
  });
}
