import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab5_xylophone/main.dart';

void main() {
  testWidgets('Lab 5 Xylophone renders 7 note keys and triggers notes 1..7', (tester) async {
    final playedNotes = <int>[];
    await tester.pumpWidget(
      XylophoneApp(onPlayNote: playedNotes.add),
    );

    for (var i = 1; i <= 7; i++) {
      final keyFinder = find.byKey(Key('xylophone_key_$i'));
      expect(keyFinder, findsOneWidget);
      await tester.tap(keyFinder);
    }
    await tester.pump();

    expect(playedNotes, [1, 2, 3, 4, 5, 6, 7]);
  });
}
