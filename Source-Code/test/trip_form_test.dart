import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:packsmart/screens/trip_form_screen.dart';

void main() {
  testWidgets('TripFormScreen shows validation errors for empty fields', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      const MaterialApp(home: TripFormScreen()),
    );

    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();

    expect(find.text('Please enter a trip name.'), findsOneWidget);
    expect(find.text('Please enter a destination.'), findsOneWidget);
    expect(find.textContaining('Duration: 3 days'), findsOneWidget);
  });
}
