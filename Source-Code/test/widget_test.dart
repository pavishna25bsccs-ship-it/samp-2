import 'package:flutter_test/flutter_test.dart';

import 'package:packsmart/app.dart';

void main() {
  testWidgets('PackSmart app shell renders dashboard and navigation', (tester) async {
    await tester.pumpWidget(const PackSmartApp(showSplash: false));
    expect(find.text('PackSmart'), findsOneWidget);
    expect(find.text('Saved trips'), findsWidgets);
    expect(find.text('Packed'), findsOneWidget);
    expect(find.text('Pending'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Trips'), findsOneWidget);
    expect(find.text('Templates'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });

  testWidgets('PackSmart splash screen displays brand tagline', (tester) async {
    await tester.pumpWidget(const PackSmartApp(showSplash: true));
    expect(find.text('PackSmart'), findsOneWidget);
    expect(find.text('Pack light. Travel smart. 100% offline.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.text('Quick shortcuts'), findsOneWidget);
  });
}
