import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scrollable_widgets_app/main.dart';

void main() {
  testWidgets('Home screen loads async content', (WidgetTester tester) async {
    await tester.pumpWidget(const KarinaApp());

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Saya Sushi Restaurant App'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);
    expect(find.text('Featured Sushi'), findsOneWidget);
    expect(find.text('Salmon Nigiri'), findsOneWidget);
    expect(find.text('Tuna Sashimi'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Dragon Roll'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    expect(find.text('California Roll'), findsOneWidget);
    expect(find.text('Dragon Roll'), findsOneWidget);
  });
}
