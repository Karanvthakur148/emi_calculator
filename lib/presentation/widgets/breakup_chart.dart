import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/emi_bloc.dart';
import 'app_card.dart';

const _principalColor = Color(0xFF4F46E5);
const _interestColor = Color(0xFFF97316);

/// Donut chart: principal vs total interest. Drawn with CustomPainter,
/// so no chart package is needed.
class BreakupChart extends StatelessWidget {
  const BreakupChart({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EmiBloc, EmiState>(
      buildWhen: (a, b) => a.result != b.result,
      builder: (context, s) {
        final r = s.result;
        if (r == null) return const SizedBox.shrink();

        final interestShare = r.totalInterest / r.totalPayment;
        final principalShare = 1 - interestShare;

        return Padding(
          padding: const EdgeInsets.only(top: 16),
          child: AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Payment breakup',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                Row(
                  children: [
                  SizedBox(
                    width: 130,
                    height: 130,
                    child: CustomPaint(
                      painter: _DonutPainter(
                        principalShare: principalShare,
                        principalColor: _principalColor,
                        interestColor: _interestColor,
                      ),
                    ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _legend(_principalColor, 'Principal', principalShare),
                        const SizedBox(height: 12),
                        _legend(_interestColor, 'Interest', interestShare),
                      ],
                    ),
                  ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _legend(Color color, String label, double share) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Expanded(child: Text(label)),
        Text('${(share * 100).toStringAsFixed(1)}%',
            style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}

class _DonutPainter extends CustomPainter {
  final double principalShare;
  final Color principalColor;
  final Color interestColor;

  _DonutPainter({
    required this.principalShare,
    required this.principalColor,
    required this.interestColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 22.0;
    final rect = Rect.fromLTWH(
      stroke / 2, stroke / 2, size.width - stroke, size.height - stroke,
    );
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.butt;

    const start = -math.pi / 2;
    final principalSweep = 2 * math.pi * principalShare;

    canvas.drawArc(rect, start, principalSweep, false, paint..color = principalColor);
    canvas.drawArc(rect, start + principalSweep, 2 * math.pi - principalSweep,
        false, paint..color = interestColor);
  }

  @override
  bool shouldRepaint(_DonutPainter old) =>
      old.principalShare != principalShare ||
      old.principalColor != principalColor ||
      old.interestColor != interestColor;
}
