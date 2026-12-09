import 'package:budget_tracker/classes/gsheetManager.dart';
import 'package:budget_tracker/widgets/monthly_average_overview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('averages totals across months that contain transactions',
      (tester) async {
    final categories = [
      CategoryBudget(
        category: 'Salary',
        type: TransactionType.income,
        monthlyValues: [100, 0, 300, ...List.filled(9, 0)],
      ),
      CategoryBudget(
        category: 'Rent',
        type: TransactionType.expense,
        monthlyValues: [-50, 0, -100, ...List.filled(9, 0)],
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MonthlyAverageOverview(categories: categories),
        ),
      ),
    );

    expect(find.text('Based on 2 months with transactions'), findsOneWidget);
    expect(find.text('€200.00'), findsOneWidget);
    expect(find.text('€75.00'), findsOneWidget);
    expect(find.text('€125.00'), findsOneWidget);
  });
}
