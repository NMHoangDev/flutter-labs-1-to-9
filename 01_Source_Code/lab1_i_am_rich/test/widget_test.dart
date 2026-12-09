import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab1_i_am_rich/main.dart';

void main() {
  testWidgets('Lab 1 I Am Rich renders AppBar and diamond image', (tester) async {
    await tester.pumpWidget(const IAmRichApp());

    expect(find.text('I Am Rich'), findsOneWidget);
    final imageFinder = find.byType(Image);
    expect(imageFinder, findsOneWidget);

    final imageWidget = tester.widget<Image>(imageFinder);
    expect(
      imageWidget.image,
      const AssetImage('assets/images/diamond.png'),
    );
  });
}
