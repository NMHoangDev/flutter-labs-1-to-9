import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lab2_mi_card/main.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    GoogleFonts.config.allowRuntimeFetching = false;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async => null,
    );
  });

  testWidgets('Lab 2 MiCard renders profile and copies contact info', (tester) async {
    await tester.pumpWidget(const MiCardApp());

    expect(find.byType(CircleAvatar), findsOneWidget);
    expect(find.text('Alex Nguyen'), findsOneWidget);
    expect(find.text('FLUTTER DEVELOPER'), findsOneWidget);
    expect(find.text('+84 912 345 678'), findsOneWidget);
    expect(find.text('developer@flutterlabs.dev'), findsOneWidget);

    await tester.tap(find.byKey(const Key('phone_tile')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Copied phone: +84 912 345 678'), findsOneWidget);

    await tester.tap(find.byKey(const Key('email_tile')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Copied email: developer@flutterlabs.dev'), findsOneWidget);
  });
}
