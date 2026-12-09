import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab8_bmi_calculator/calculator_brain.dart';
import 'package:lab8_bmi_calculator/main.dart';

void main() {
  group('CalculatorBrain BMI categories', () {
    test('Calculates normal BMI correctly', () {
      final calc = CalculatorBrain(height: 180, weight: 65);
      expect(calc.calculateBMI(), '20.1');
      expect(calc.getResult(), 'NORMAL');
    });

    test('Calculates overweight BMI correctly', () {
      final calc = CalculatorBrain(height: 170, weight: 85);
      expect(calc.calculateBMI(), '29.4');
      expect(calc.getResult(), 'OVERWEIGHT');
    });

    test('Calculates underweight BMI correctly', () {
      final calc = CalculatorBrain(height: 180, weight: 52);
      expect(calc.calculateBMI(), '16.0');
      expect(calc.getResult(), 'UNDERWEIGHT');
    });
  });

  testWidgets('Lab 8 BMI Calculator adjusts inputs, calculates result, and navigates back', (tester) async {
    await tester.pumpWidget(const BMICalculator());

    expect(find.text('BMI CALCULATOR'), findsOneWidget);
    expect(find.text('65'), findsOneWidget);

    await tester.tap(find.byKey(const Key('female_card')));
    await tester.tap(find.byKey(const Key('weight_plus_btn')));
    await tester.pump();
    expect(find.text('66'), findsOneWidget);

    await tester.tap(find.byKey(const Key('calculate_btn')));
    await tester.pumpAndSettle();

    expect(find.text('Your Result'), findsOneWidget);
    expect(find.text('NORMAL'), findsOneWidget);
    expect(find.text('20.4'), findsOneWidget);

    await tester.tap(find.byKey(const Key('recalculate_btn')));
    await tester.pumpAndSettle();
    expect(find.text('HEIGHT'), findsOneWidget);
  });
}
