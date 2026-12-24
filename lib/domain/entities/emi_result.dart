import 'package:equatable/equatable.dart';

class EmiResult extends Equatable {
  final double monthlyEmi;
  final double totalInterest;
  final double totalPayment;
  final double principal;

  const EmiResult({
    required this.monthlyEmi,
    required this.totalInterest,
    required this.totalPayment,
    required this.principal,
  });

  @override
  List<Object?> get props => [monthlyEmi, totalInterest, totalPayment, principal];
}
