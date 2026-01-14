// This is a basic Flutter widget test for MedDose app.

import 'package:flutter_test/flutter_test.dart';
import 'package:meddose/main.dart';

void main() {
  testWidgets('App launches successfully', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MedDoseApp());

    // Verify that the app bar title is displayed
    expect(find.text('Medicine Reminder'), findsOneWidget);
  });
}
