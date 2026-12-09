import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab7_destini/main.dart';
import 'package:lab7_destini/story_brain.dart';

void main() {
  group('StoryBrain branching paths', () {
    test('Path 0 -> 1 -> 3 then restart', () {
      final brain = StoryBrain();
      expect(brain.currentStoryNumber, 0);
      expect(brain.buttonShouldBeVisible(), isTrue);

      brain.nextStory(2);
      expect(brain.currentStoryNumber, 1);
      expect(brain.buttonShouldBeVisible(), isTrue);

      brain.nextStory(2);
      expect(brain.currentStoryNumber, 3);
      expect(brain.buttonShouldBeVisible(), isFalse);

      brain.nextStory(1);
      expect(brain.currentStoryNumber, 0);
    });

    test('Path 0 -> 1 -> 2 -> 4', () {
      final brain = StoryBrain();
      brain.nextStory(2);
      brain.nextStory(1);
      expect(brain.currentStoryNumber, 2);
      brain.nextStory(2);
      expect(brain.currentStoryNumber, 4);
      expect(brain.buttonShouldBeVisible(), isFalse);
    });

    test('Path 0 -> 2 -> 5', () {
      final brain = StoryBrain();
      brain.nextStory(1);
      expect(brain.currentStoryNumber, 2);
      brain.nextStory(1);
      expect(brain.currentStoryNumber, 5);
      expect(brain.buttonShouldBeVisible(), isFalse);
    });
  });

  testWidgets('Lab 7 Destini traverses to ending, hides Choice 2, and restarts', (tester) async {
    await tester.pumpWidget(const Destini());

    expect(find.byKey(const Key('choice1_btn')), findsOneWidget);
    expect(find.byKey(const Key('choice2_btn')), findsOneWidget);

    await tester.tap(find.byKey(const Key('choice1_btn')));
    await tester.pump();
    expect(find.textContaining('cassette tape of Elton John'), findsOneWidget);

    await tester.tap(find.byKey(const Key('choice1_btn')));
    await tester.pump();

    expect(find.text('Restart'), findsOneWidget);
    expect(find.byKey(const Key('choice2_btn')), findsNothing);

    await tester.tap(find.byKey(const Key('choice1_btn')));
    await tester.pump();
    expect(find.textContaining('hitchhike'), findsOneWidget);
    expect(find.byKey(const Key('choice2_btn')), findsOneWidget);
  });
}
