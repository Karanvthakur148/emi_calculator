import 'package:equatable/equatable.dart';

/// One month of the amortization schedule.
class ScheduleRow extends Equatable {
  final int month;
  final double principalPaid;
  final double interestPaid;
  final double balance;

  const ScheduleRow({
    required this.month,
    required this.principalPaid,
    required this.interestPaid,
    required this.balance,
  });

  @override
  List<Object?> get props => [month, principalPaid, interestPaid, balance];
}
