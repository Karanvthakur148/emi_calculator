import 'dart:math' as math;

import '../entities/emi_result.dart';
import '../entities/loan_input.dart';

/// EMI = P * r * (1+r)^n / ((1+r)^n - 1)
///   P = principal, r = monthly rate (annual / 12 / 100), n = months
/// Pure Dart: no Flutter / UI imports, so it is trivially unit-testable.
class CalculateEmi {
  const CalculateEmi();

  EmiResult call(LoanInput input) {
    final p = input.principal;
    final n = input.tenureMonths;
    final r = input.annualRatePercent / 12 / 100;

    final double emi;
    if (r == 0) {
      emi = p / n;
    } else {
      final factor = math.pow(1 + r, n).toDouble();
      emi = p * r * factor / (factor - 1);
    }

    final total = emi * n;
    return EmiResult(
      monthlyEmi: emi,
      totalPayment: total,
      totalInterest: total - p,
      principal: p,
    );
  }
}
