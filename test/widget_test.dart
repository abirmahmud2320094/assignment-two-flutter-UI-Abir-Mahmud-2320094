import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:assignment_two_flutter_ui_abir_mahmud_2320094/main.dart';

void main() {
  testWidgets('bottom navigation and swiping change the selected page', (
    tester,
  ) async {
    await tester.pumpWidget(const StudyPlannerApp());

    expect(find.text('Good morning,'), findsOneWidget);

    final tasksTab = find.descendant(
      of: find.byType(BottomNavigationBar),
      matching: find.text('Tasks'),
    );
    await tester.tap(tasksTab);
    await tester.pumpAndSettle();
    expect(find.text('Search tasks, courses...'), findsOneWidget);

    final progressTab = find.descendant(
      of: find.byType(BottomNavigationBar),
      matching: find.text('Progress'),
    );
    await tester.tap(progressTab);
    await tester.pumpAndSettle();
    expect(find.text('9h 21m of 12h goal'), findsOneWidget);

    await tester.drag(find.byType(PageView), const Offset(500, 0));
    await tester.pumpAndSettle();
    expect(find.text('Personal details'), findsOneWidget);
  });

  testWidgets('tasks can be completed and a new task can be added', (
    tester,
  ) async {
    await tester.pumpWidget(const StudyPlannerApp());

    final tasksTab = find.descendant(
      of: find.byType(BottomNavigationBar),
      matching: find.text('Tasks'),
    );
    await tester.tap(tasksTab);
    await tester.pumpAndSettle();

    final firstCheckbox = find.byType(Checkbox).first;
    expect(tester.widget<Checkbox>(firstCheckbox).value, isFalse);
    await tester.tap(firstCheckbox);
    await tester.pumpAndSettle();
    expect(tester.widget<Checkbox>(firstCheckbox).value, isTrue);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.byType(TextField),
      ),
      'Review lecture notes',
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Add'));
    await tester.pumpAndSettle();

    expect(find.text('Review lecture notes'), findsOneWidget);
  });
}
