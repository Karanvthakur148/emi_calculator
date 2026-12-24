part of 'emi_bloc.dart';

enum LoanField { amount, rate, tenure }

class EmiState extends Equatable {
  final String amount;
  final String rate;
  final String tenure;
  final TenureUnit unit;

  /// Fields the user has interacted with. Errors are shown only for these,
  /// so the form doesn't open full of red messages.
  final Set<LoanField> touched;

  final String? amountError;
  final String? rateError;
  final String? tenureError;

  /// Non-null only when all three inputs are valid.
  final EmiResult? result;

  /// Month-by-month breakup; empty when [result] is null.
  final List<ScheduleRow> schedule;

  const EmiState({
    this.amount = '',
    this.rate = '',
    this.tenure = '',
    this.unit = TenureUnit.years,
    this.touched = const {},
    this.amountError,
    this.rateError,
    this.tenureError,
    this.result,
    this.schedule = const [],
  });

  @override
  List<Object?> get props => [
        amount, rate, tenure, unit, touched,
        amountError, rateError, tenureError, result, schedule,
      ];
}
