import 'package:f_tracker/app/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('app starts on the Daily screen and can switch tabs', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: FTrackerApp()));

    expect(find.widgetWithText(AppBar, 'Daily'), findsOneWidget);

    await tester.tap(find.text('Monthly plan'));
    await tester.pumpAndSettle();

    expect(find.widgetWithText(AppBar, 'Monthly plan'), findsOneWidget);
  });
}
