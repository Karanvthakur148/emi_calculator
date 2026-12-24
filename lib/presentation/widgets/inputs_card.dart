import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/tenure_unit.dart';
import '../bloc/emi_bloc.dart';

class InputsCard extends StatelessWidget {
  const InputsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<EmiBloc>();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: BlocBuilder<EmiBloc, EmiState>(
          builder: (context, s) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                decoration: InputDecoration(
                  labelText: 'Loan amount',
                  prefixText: '₹ ',
                  errorText: s.amountError,
                  border: const OutlineInputBorder(),
                ),
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                ],
                onChanged: (v) => bloc.add(AmountChanged(v)),
              ),
              const SizedBox(height: 16),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Interest rate (per year)',
                  suffixText: '%',
                  errorText: s.rateError,
                  border: const OutlineInputBorder(),
                ),
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                ],
                onChanged: (v) => bloc.add(RateChanged(v)),
              ),
              const SizedBox(height: 16),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Tenure',
                  errorText: s.tenureError,
                  border: const OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (v) => bloc.add(TenureChanged(v)),
              ),
              const SizedBox(height: 12),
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
          ),
        ),
      ),
    );
  }
}
