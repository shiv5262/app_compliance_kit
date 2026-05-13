import 'package:flutter_test/flutter_test.dart';

import 'package:example/main.dart';

void main() {
  testWidgets('Example app builds home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const ExampleApp());

    expect(find.text('App Compliance Kit Example'), findsOneWidget);
    expect(find.text('Open Compliance Center'), findsOneWidget);
  });
}
