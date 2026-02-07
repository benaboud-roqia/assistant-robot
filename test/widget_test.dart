import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:salah/main.dart';

void main() {
  testWidgets('Application démarre correctement', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const RobotAssistantApp());

    // Vérifier que l'application démarre
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
