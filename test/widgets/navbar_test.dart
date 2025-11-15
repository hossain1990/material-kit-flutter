import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_kit_flutter/widgets/navbar.dart';

void main() {
  testWidgets('Navbar renders correctly with title', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        appBar: Navbar(
          title: 'Test Title',
        ),
      ),
    ));

    expect(find.text('Test Title'), findsOneWidget);
  });

  testWidgets('Navbar back button navigates back', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(
      initialRoute: '/second',
      routes: {
        '/': (context) => Scaffold(appBar: Navbar()),
        '/second': (context) => Scaffold(
            appBar: Navbar(
              title: 'Second Page',
              backButton: true,
            ),
            body: Container()),
      },
    ));

    expect(find.text('Second Page'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back_ios));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
  });
}
