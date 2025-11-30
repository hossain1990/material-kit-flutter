import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_test_utils/image_test_utils.dart';
import 'package:material_kit_flutter/screens/home.dart';
import 'package:material_kit_flutter/screens/pro.dart';
import 'package:material_kit_flutter/widgets/card-horizontal.dart';
import 'package:material_kit_flutter/widgets/card-small.dart';
import 'package:material_kit_flutter/widgets/card-square.dart';

void main() {
  testWidgets('Home screen has a title and all cards are present', (WidgetTester tester) async {
    provideMockedNetworkImages(() async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(MaterialApp(
        initialRoute: '/home',
        routes: {
          '/home': (context) => Home(),
          '/pro': (context) => Pro(),
        },
      ));
      await tester.pumpAndSettle();

      // Verify that our title is present.
      expect(find.text('Home'), findsOneWidget);

      // Verify that the horizontal cards are present with the correct titles
      expect(find.widgetWithText(CardHorizontal, "Hardly Anything Takes More Coura..."), findsOneWidget);
      expect(find.widgetWithText(CardHorizontal, "Curious Blossom Skin Care Kit."), findsOneWidget);
    });
  });

  testWidgets('Tapping on a CardHorizontal navigates to Pro screen', (WidgetTester tester) async {
    provideMockedNetworkImages(() async {
      await tester.pumpWidget(MaterialApp(
        initialRoute: '/home',
        routes: {
          '/home': (context) => Home(),
          '/pro': (context) => Pro(),
        },
      ));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(CardHorizontal).first);
      await tester.pumpAndSettle();

      expect(find.byType(Pro), findsOneWidget);
    });
  });

  testWidgets('Tapping on a CardSmall navigates to Pro screen', (WidgetTester tester) async {
    provideMockedNetworkImages(() async {
      await tester.pumpWidget(MaterialApp(
        initialRoute: '/home',
        routes: {
          '/home': (context) => Home(),
          '/pro': (context) => Pro(),
        },
      ));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(CardSmall).first);
      await tester.pumpAndSettle();

      expect(find.byType(Pro), findsOneWidget);
    });
  });

  testWidgets('Tapping on a CardSquare navigates to Pro screen', (WidgetTester tester) async {
    provideMockedNetworkImages(() async {
      await tester.pumpWidget(MaterialApp(
        initialRoute: '/home',
        routes: {
          '/home': (context) => Home(),
          '/pro': (context) => Pro(),
        },
      ));
      await tester.pumpAndSettle();

      // Scroll to the bottom to ensure the CardSquare is visible
      await tester.drag(find.byType(SingleChildScrollView), const Offset(0.0, -1000.0));
      await tester.pumpAndSettle();

      // Find the cta text within the CardSquare
      final ctaFinder = find.descendant(
        of: find.byType(CardSquare),
        matching: find.text("View article"),
      );

      await tester.tap(ctaFinder);
      await tester.pumpAndSettle();

      expect(find.byType(Pro), findsOneWidget);
    });
  });
}
