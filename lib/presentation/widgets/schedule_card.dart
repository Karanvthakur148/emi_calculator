import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../bloc/emi_bloc.dart';
import 'app_card.dart';

final _inr0 = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0);

/// Collapsible month-by-month amortization table.
class ScheduleCard extends StatelessWidget {
  const ScheduleCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EmiBloc, EmiState>(
      buildWhen: (a, b) => a.schedule != b.schedule,
      builder: (context, s) {
        if (s.schedule.isEmpty) return const SizedBox.shrink();
        const headerStyle = TextStyle(fontWeight: FontWeight.bold, fontSize: 12);

        return Padding(
          padding: const EdgeInsets.only(top: 16),
          child: AppCard(
            padding: EdgeInsets.zero,
            child: Theme(
              data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                shape: const Border(),
                collapsedShape: const Border(),
                title: const Text('Amortization schedule',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${s.schedule.length} monthly instalments'),
                childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Row(children: [
                      _cell('Month', headerStyle, flex: 2),
                      _cell('Principal', headerStyle, right: true, flex: 3),
                      _cell('Interest', headerStyle, right: true, flex: 3),
                      _cell('Balance', headerStyle, right: true, flex: 4),
                    ]),
                  ),
                  const Divider(),
                  SizedBox(
                    height: 320,
                    child: ListView.builder(
                      itemCount: s.schedule.length,
                      itemExtent: 34,
                      itemBuilder: (_, i) {
                        final row = s.schedule[i];
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                            color: i.isEven ? const Color(0xFFF7F8FF) : null,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(children: [
                            _cell('${row.month}', null, flex: 2),
                            _cell(_inr0.format(row.principalPaid), null,
                                right: true, flex: 3),
                            _cell(_inr0.format(row.interestPaid), null,
                                right: true, flex: 3),
                            _cell(_inr0.format(row.balance), null,
                                right: true, flex: 4),
                          ]),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _cell(String text, TextStyle? style,
      {bool right = false, required int flex}) {
    return Expanded(
      flex: flex,
      child: Align(
        alignment: right ? Alignment.centerRight : Alignment.centerLeft,
        child: Text(text, style: style, overflow: TextOverflow.ellipsis),
      ),
    );
  }
}
