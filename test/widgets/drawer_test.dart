import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_test_utils/image_test_utils.dart';
import 'package:material_kit_flutter/widgets/drawer.dart';

void main() {
  testWidgets('MaterialDrawer can be opened', (WidgetTester tester) async {
    provideMockedNetworkImages(() async {
      final scaffoldKey = GlobalKey<ScaffoldState>();
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            key: scaffoldKey,
            drawer: MaterialDrawer(currentPage: 'Home'),
            body: Text('Home Body'),
          ),
        ),
      );
      await tester.pump(); // Let the scaffold build

      expect(find.text('Rachel Brown'), findsNothing); // Drawer is closed

      scaffoldKey.currentState.openDrawer();
      await tester.pumpAndSettle();

      expect(find.text('Rachel Brown'), findsOneWidget); // Drawer is open
    });
  });
}
