import 'package:flutter_test/flutter_test.dart';

import 'package:packsmart/app.dart';

void main() {
  testWidgets('PackSmart app shell renders navigation', (tester) async {
    await tester.pumpWidget(const PackSmartApp());
    expect(find.text('PackSmart'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Trips'), findsOneWidget);
    expect(find.text('Templates'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });
}
