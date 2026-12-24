import 'package:equatable/equatable.dart';

/// Validated input for an EMI calculation. Tenure is always in months.
class LoanInput extends Equatable {
  final double principal;
  final double annualRatePercent;
  final int tenureMonths;

  const LoanInput({
    required this.principal,
    required this.annualRatePercent,
    required this.tenureMonths,
  });

  @override
  List<Object?> get props => [principal, annualRatePercent, tenureMonths];
}
