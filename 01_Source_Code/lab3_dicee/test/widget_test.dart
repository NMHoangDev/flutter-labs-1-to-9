import 'dart:math';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab3_dicee/main.dart';

void main() {
  testWidgets('Lab 3 Dicee rolls both dice on tap and updates roll count', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: DicePage(random: Random(42)),
        ),
      ),
    );

    expect(find.text('Total: 2 • Rolls: 0'), findsOneWidget);
    var images = tester.widgetList<Image>(find.byType(Image)).toList();
    expect((images[0].image as AssetImage).assetName, 'assets/images/dice1.png');
    expect((images[1].image as AssetImage).assetName, 'assets/images/dice1.png');

    await tester.tap(find.byKey(const Key('left_dice_btn')));
    await tester.pump();
    expect(find.textContaining('Rolls: 1'), findsOneWidget);

    await tester.tap(find.byKey(const Key('right_dice_btn')));
    await tester.pump();
    expect(find.textContaining('Rolls: 2'), findsOneWidget);

    images = tester.widgetList<Image>(find.byType(Image)).toList();
    final leftAsset = (images[0].image as AssetImage).assetName;
    final rightAsset = (images[1].image as AssetImage).assetName;
    expect(RegExp(r'assets/images/dice[1-6]\.png').hasMatch(leftAsset), isTrue);
    expect(RegExp(r'assets/images/dice[1-6]\.png').hasMatch(rightAsset), isTrue);
  });
}
