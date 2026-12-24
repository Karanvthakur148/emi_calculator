import 'package:emi_calculator/domain/entities/loan_input.dart';
import 'package:emi_calculator/domain/entities/tenure_unit.dart';
import 'package:emi_calculator/domain/usecases/calculate_emi.dart';
import 'package:emi_calculator/domain/usecases/generate_schedule.dart';
import 'package:emi_calculator/domain/validators/loan_validator.dart';
import 'package:emi_calculator/presentation/bloc/emi_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CalculateEmi', () {
    const calc = CalculateEmi();

    test('10L @ 10% for 12 months', () {
      final r = calc(const LoanInput(
          principal: 1000000, annualRatePercent: 10, tenureMonths: 12));
      expect(r.monthlyEmi, closeTo(87915.89, 0.5));
      expect(r.totalInterest, closeTo(r.monthlyEmi * 12 - 1000000, 0.01));
    });

    test('zero rate falls back to principal / months', () {
      final r = calc(const LoanInput(
          principal: 120000, annualRatePercent: 0, tenureMonths: 12));
      expect(r.monthlyEmi, 10000);
      expect(r.totalInterest, 0);
    });
  });

  group('GenerateSchedule', () {
    test('rows add up to principal and total interest, ends at zero', () {
      const input = LoanInput(
          principal: 500000, annualRatePercent: 9, tenureMonths: 60);
      final result = const CalculateEmi()(input);
      final rows = const GenerateSchedule()(input, result.monthlyEmi);

      expect(rows.length, 60);
      expect(rows.last.balance, 0);
      expect(rows.fold<double>(0, (a, r) => a + r.principalPaid),
          closeTo(500000, 0.5));
      expect(rows.fold<double>(0, (a, r) => a + r.interestPaid),
          closeTo(result.totalInterest, 0.5));
    });
  });

  group('LoanValidator', () {
    test('amount', () {
      expect(LoanValidator.amount(''), isNotNull);
      expect(LoanValidator.amount('500'), isNotNull);
      expect(LoanValidator.amount('500000'), isNull);
    });
    test('rate', () {
      expect(LoanValidator.rate('0'), isNotNull);
      expect(LoanValidator.rate('51'), isNotNull);
      expect(LoanValidator.rate('8.5'), isNull);
    });
    test('tenure depends on unit', () {
      expect(LoanValidator.tenure('31', TenureUnit.years), isNotNull);
      expect(LoanValidator.tenure('31', TenureUnit.months), isNull);
      expect(LoanValidator.tenure('361', TenureUnit.months), isNotNull);
    });
  });

  group('EmiBloc', () {
    test('emits result only when all inputs are valid', () async {
      final bloc = EmiBloc(const CalculateEmi());
      bloc.add(const AmountChanged('500000'));
      bloc.add(const RateChanged('9'));
      bloc.add(const TenureChanged('5'));
      await Future<void>.delayed(Duration.zero);
      expect(bloc.state.result, isNotNull);
      expect(bloc.state.schedule.length, 60);

      bloc.add(const RateChanged('999'));
      await Future<void>.delayed(Duration.zero);
      expect(bloc.state.result, isNull);
      expect(bloc.state.schedule, isEmpty);
      expect(bloc.state.rateError, isNotNull);
      await bloc.close();
    });
  });
}
