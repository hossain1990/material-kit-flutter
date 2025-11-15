import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_test_utils/image_test_utils.dart';
import 'package:material_kit_flutter/screens/home.dart';
import 'package:material_kit_flutter/widgets/card-horizontal.dart';

void main() {
  testWidgets('Home screen has a title and all cards are present', (WidgetTester tester) async {
    provideMockedNetworkImages(() async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(MaterialApp(home: Home()));
      await tester.pumpAndSettle();

      // Verify that our title is present.
      expect(find.text('Home'), findsOneWidget);

      // Verify that the horizontal cards are present with the correct titles
      expect(find.widgetWithText(CardHorizontal, "Hardly Anything Takes More Coura..."), findsOneWidget);
      expect(find.widgetWithText(CardHorizontal, "Curious Blossom Skin Care Kit."), findsOneWidget);
    });
  });
}
