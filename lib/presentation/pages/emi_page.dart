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
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFEEF0FF), Colors.white, Color(0xFFF6F0FF)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1040),
                child: LayoutBuilder(
                  builder: (context, c) {
                    final wide = c.maxWidth >= 820;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const _Header(),
                        const SizedBox(height: 16),
                        if (wide)
                          const Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: InputsCard()),
                              SizedBox(width: 24),
                              Expanded(
                                child: Column(
                                  children: [ResultCard(), BreakupChart()],
                                ),
                              ),
                            ],
                          )
                        else
                          const Column(
                            children: [
                              InputsCard(),
                              SizedBox(height: 16),
                              ResultCard(),
                              BreakupChart(),
                            ],
                          ),
                        const ScheduleCard(),
                        const SizedBox(height: 28),
                        const Center(
                          child: Text(
                            'Built with Flutter · BLoC · Clean Architecture',
                            style: TextStyle(
                                color: Color(0xFF8A8FA8), fontSize: 12),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: const LinearGradient(
              colors: [Color(0xFF4F46E5), Color(0xFF7C3AED)],
            ),
          ),
          child: const Icon(Icons.calculate_rounded,
              color: Colors.white, size: 28),
        ),
        const SizedBox(width: 14),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Loan EMI Calculator',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
              SizedBox(height: 2),
              Text('Plan your loan in seconds',
                  style: TextStyle(color: Color(0xFF6B7090))),
            ],
          ),
        ),
      ],
    );
  }
}
