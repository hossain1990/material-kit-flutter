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

  testWidgets('Navbar tag selection works correctly', (WidgetTester tester) async {
    final List<String> tags = ['Fashion', 'Beauty', 'Kids'];
    String selectedTag = tags[0];

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        appBar: Navbar(
          tags: tags,
          getCurrentPage: (tag) {
            selectedTag = tag;
          },
        ),
      ),
    ));

    expect(find.text(tags[0]), findsOneWidget);
    expect(find.text(tags[1]), findsOneWidget);
    expect(find.text(tags[2]), findsOneWidget);

    await tester.tap(find.text(tags[1]));
    await tester.pumpAndSettle();

    expect(selectedTag, tags[1]);
  });
}
