import 'dart:math';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab4_magic_8_ball/main.dart';

void main() {
  testWidgets('Lab 4 Magic 8 Ball renders title and updates ball on tap', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          appBar: AppBar(title: const Text('Ask Me Anything')),
          body: Ball(random: Random(7)),
        ),
      ),
    );

    expect(find.text('Ask Me Anything'), findsOneWidget);
    expect(find.text('Tap the Magic 8 Ball to ask a question'), findsOneWidget);
    final initialImage = tester.widget<Image>(find.byType(Image));
    expect((initialImage.image as AssetImage).assetName, 'assets/images/ball1.png');

    await tester.tap(find.byKey(const Key('magic_ball_btn')));
    await tester.pumpAndSettle();

    expect(find.textContaining('Asked: 1'), findsOneWidget);
    final updatedImage = tester.widget<Image>(find.byType(Image));
    final updatedName = (updatedImage.image as AssetImage).assetName;
    expect(RegExp(r'assets/images/ball[1-5]\.png').hasMatch(updatedName), isTrue);
  });
}
