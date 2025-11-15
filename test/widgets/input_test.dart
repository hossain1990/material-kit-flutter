import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_kit_flutter/widgets/input.dart';

void main() {
  testWidgets('Input widget renders correctly and handles input', (WidgetTester tester) async {
    String changedValue;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Input(
          placeholder: 'Test Placeholder',
          onChanged: (value) {
            changedValue = value;
          },
        ),
      ),
    ));

    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('Test Placeholder'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'test');
    expect(changedValue, 'test');
  });
}
