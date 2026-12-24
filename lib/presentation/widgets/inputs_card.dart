import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/tenure_unit.dart';
import '../bloc/emi_bloc.dart';
import 'app_card.dart';
import 'loan_slider_field.dart';

class InputsCard extends StatelessWidget {
  const InputsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<EmiBloc>();
    return AppCard(
      child: BlocBuilder<EmiBloc, EmiState>(
        builder: (context, s) {
          final years = s.unit == TenureUnit.years;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Loan details',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              LoanSliderField(
                label: 'Loan amount',
                value: s.amount,
                error: s.amountError,
                prefix: '₹ ',
                min: 100000,
                max: 10000000,
                divisions: 99,
                minLabel: '₹1 L',
                maxLabel: '₹1 Cr',
                format: (v) => v.round().toString(),
                onChanged: (v) => bloc.add(AmountChanged(v)),
              ),
              const SizedBox(height: 8),
              LoanSliderField(
                label: 'Interest rate (per year)',
                value: s.rate,
                error: s.rateError,
                suffix: '%',
                min: 1,
                max: 30,
                divisions: 58,
                minLabel: '1%',
                maxLabel: '30%',
                format: (v) => v.toStringAsFixed(1),
                onChanged: (v) => bloc.add(RateChanged(v)),
              ),
              const SizedBox(height: 8),
              LoanSliderField(
                label: 'Tenure',
                value: s.tenure,
                error: s.tenureError,
                suffix: years ? 'years' : 'months',
                decimal: false,
                min: 1,
                max: years ? 30 : 360,
                divisions: years ? 29 : 359,
                minLabel: years ? '1 yr' : '1 mo',
                maxLabel: years ? '30 yrs' : '360 mo',
                format: (v) => v.round().toString(),
                onChanged: (v) => bloc.add(TenureChanged(v)),
              ),
              const SizedBox(height: 8),
              SegmentedButton<TenureUnit>(
                segments: const [
                  ButtonSegment(value: TenureUnit.years, label: Text('Years')),
                  ButtonSegment(value: TenureUnit.months, label: Text('Months')),
                ],
                selected: {s.unit},
                onSelectionChanged: (sel) =>
                    bloc.add(TenureUnitChanged(sel.first)),
              ),
            ],
          );
        },
      ),
    );
  }
}
