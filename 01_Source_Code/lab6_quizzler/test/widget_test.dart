import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab6_quizzler/main.dart';
import 'package:lab6_quizzler/quiz_brain.dart';

void main() {
  test('QuizBrain holds 13 questions, tracks end, and resets cleanly', () {
    final brain = QuizBrain();
    expect(brain.totalQuestions, 13);
    expect(brain.currentQuestionNumber, 1);
    expect(brain.isFinished(), isFalse);

    for (var i = 0; i < 12; i++) {
      brain.nextQuestion();
    }
    expect(brain.currentQuestionNumber, 13);
    expect(brain.isFinished(), isTrue);

    brain.nextQuestion();
    expect(brain.currentQuestionNumber, 13);

    brain.reset();
    expect(brain.currentQuestionNumber, 1);
    expect(brain.isFinished(), isFalse);
  });

  testWidgets('Lab 6 Quizzler completes all 13 questions, shows score dialog, and restarts', (tester) async {
    await tester.pumpWidget(const Quizzler());

    expect(find.text('Question 1 / 13'), findsOneWidget);
    expect(find.text('Some cats are actually allergic to humans'), findsOneWidget);

    for (var i = 0; i < 13; i++) {
      await tester.tap(find.byKey(const Key('true_btn')));
      await tester.pump();
    }
    await tester.pumpAndSettle();

    expect(find.text('Finished!'), findsOneWidget);
    expect(find.text('You scored 10 / 13'), findsOneWidget);

    await tester.tap(find.byKey(const Key('restart_quiz_btn')));
    await tester.pumpAndSettle();

    expect(find.text('Question 1 / 13'), findsOneWidget);
    expect(find.text('Some cats are actually allergic to humans'), findsOneWidget);
  });
}
