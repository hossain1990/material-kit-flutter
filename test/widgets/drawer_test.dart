import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_test_utils/image_test_utils.dart';
import 'package:material_kit_flutter/widgets/drawer.dart';

void main() {
  testWidgets('MaterialDrawer renders correctly and navigates', (WidgetTester tester) async {
    provideMockedNetworkImages(() async {
      final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
      await tester.pumpWidget(MaterialApp(
        initialRoute: '/home',
        routes: {
          '/home': (context) => Scaffold(
                key: scaffoldKey,
                drawer: MaterialDrawer(currentPage: 'Home'),
                body: Container(),
              ),
          '/woman': (context) => Scaffold(
                body: Text('Woman Page'),
              ),
        },
      ));

      scaffoldKey.currentState.openDrawer();
      await tester.pumpAndSettle();

      expect(find.text('Rachel Brown'), findsOneWidget);

      await tester.tap(find.text('Woman'));
      await tester.pumpAndSettle();

      expect(find.text('Woman Page'), findsOneWidget);
    });
  });
}
