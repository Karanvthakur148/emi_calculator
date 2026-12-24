import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../bloc/emi_bloc.dart';

final _inr = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 2);

class ResultCard extends StatelessWidget {
  const ResultCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: BlocBuilder<EmiBloc, EmiState>(
          builder: (context, s) {
            final r = s.result;
            if (r == null) {
              return const Text(
                'Enter valid loan details to see your EMI.',
                textAlign: TextAlign.center,
              );
            }
            final theme = Theme.of(context);
            return Column(
              children: [
                Text('Monthly EMI', style: theme.textTheme.labelLarge),
                const SizedBox(height: 4),
                Text(
                  _inr.format(r.monthlyEmi),
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Divider(height: 32),
                _row('Principal amount', _inr.format(r.principal)),
                _row('Total interest', _inr.format(r.totalInterest)),
                _row('Total payment', _inr.format(r.totalPayment), bold: true),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _row(String label, String value, {bool bold = false}) {
    final style = TextStyle(fontWeight: bold ? FontWeight.bold : null);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(label, style: style), Text(value, style: style)],
      ),
    );
  }
}
