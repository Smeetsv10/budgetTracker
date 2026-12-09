import 'package:budget_tracker/classes/gsheetManager.dart';
import 'package:flutter/material.dart';

class MonthlyAverageOverview extends StatelessWidget {
  final List<CategoryBudget> categories;

  const MonthlyAverageOverview({
    super.key,
    required this.categories,
  });

  @override
  Widget build(BuildContext context) {
    var monthsWithData = 0;
    var totalIncome = 0.0;
    var totalExpenses = 0.0;

    for (var monthIndex = 0; monthIndex < 12; monthIndex++) {
      var monthlyIncome = 0.0;
      var monthlyExpenses = 0.0;

      for (final category in categories) {
        if (monthIndex >= category.monthlyValues.length) continue;

        final amount = category.monthlyValues[monthIndex].abs();
        if (category.type == TransactionType.income) {
          monthlyIncome += amount;
        } else {
          monthlyExpenses += amount;
        }
      }

      if (monthlyIncome > 0.001 || monthlyExpenses > 0.001) {
        monthsWithData++;
        totalIncome += monthlyIncome;
        totalExpenses += monthlyExpenses;
      }
    }

    final averageIncome =
        monthsWithData == 0 ? 0.0 : totalIncome / monthsWithData;
    final averageExpenses =
        monthsWithData == 0 ? 0.0 : totalExpenses / monthsWithData;
    final averageBalance = averageIncome - averageExpenses;

    return Card(
      color: const Color(0xFF1E1E2C),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Monthly Average Overview',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Based on $monthsWithData ${monthsWithData == 1 ? 'month' : 'months'} with transactions',
              style: const TextStyle(color: Colors.white54, fontSize: 12),
            ),
            const SizedBox(height: 16),
            LayoutBuilder(
              builder: (context, constraints) {
                final itemWidth = constraints.maxWidth < 480
                    ? constraints.maxWidth
                    : (constraints.maxWidth - 24) / 3;

                return Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _AverageValue(
                      label: 'Income',
                      amount: averageIncome,
                      color: Colors.tealAccent,
                      width: itemWidth,
                    ),
                    _AverageValue(
                      label: 'Expenses',
                      amount: averageExpenses,
                      color: Colors.redAccent,
                      width: itemWidth,
                    ),
                    _AverageValue(
                      label: 'Net balance',
                      amount: averageBalance,
                      color: averageBalance >= 0
                          ? Colors.tealAccent
                          : Colors.redAccent,
                      width: itemWidth,
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _AverageValue extends StatelessWidget {
  final String label;
  final double amount;
  final Color color;
  final double width;

  const _AverageValue({
    required this.label,
    required this.amount,
    required this.color,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF2C2C3E),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
          const SizedBox(height: 4),
          Text(
            '€${amount.toStringAsFixed(2)}',
            style: TextStyle(
              color: color,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
