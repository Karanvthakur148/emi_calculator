import 'package:flutter/material.dart';

import '../widgets/breakup_chart.dart';
import '../widgets/inputs_card.dart';
import '../widgets/result_card.dart';
import '../widgets/schedule_card.dart';

class EmiPage extends StatelessWidget {
  const EmiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Loan EMI Calculator')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: const Column(
              children: [
                InputsCard(),
                SizedBox(height: 16),
                ResultCard(),
                BreakupChart(),
                ScheduleCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
