import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/emi_result.dart';
import '../../domain/entities/loan_input.dart';
import '../../domain/entities/schedule_row.dart';
import '../../domain/entities/tenure_unit.dart';
import '../../domain/usecases/calculate_emi.dart';
import '../../domain/usecases/generate_schedule.dart';
import '../../domain/validators/loan_validator.dart';

part 'emi_event.dart';
part 'emi_state.dart';

class EmiBloc extends Bloc<EmiEvent, EmiState> {
  final CalculateEmi _calculateEmi;
  final GenerateSchedule _generateSchedule;

  EmiBloc(this._calculateEmi, [this._generateSchedule = const GenerateSchedule()])
      : super(const EmiState()) {
    on<AmountChanged>(
        (e, emit) => emit(_evaluate(amount: e.value, touch: LoanField.amount)));
    on<RateChanged>(
        (e, emit) => emit(_evaluate(rate: e.value, touch: LoanField.rate)));
    on<TenureChanged>(
        (e, emit) => emit(_evaluate(tenure: e.value, touch: LoanField.tenure)));
    on<TenureUnitChanged>(
        (e, emit) => emit(_evaluate(unit: e.unit, touch: LoanField.tenure)));
  }

  EmiState _evaluate({
    String? amount,
    String? rate,
    String? tenure,
    TenureUnit? unit,
    required LoanField touch,
  }) {
    final a = amount ?? state.amount;
    final r = rate ?? state.rate;
    final t = tenure ?? state.tenure;
    final u = unit ?? state.unit;
    final touched = {...state.touched, touch};

    final aErr = LoanValidator.amount(a);
    final rErr = LoanValidator.rate(r);
    final tErr = LoanValidator.tenure(t, u);

    EmiResult? result;
    var schedule = const <ScheduleRow>[];
    if (aErr == null && rErr == null && tErr == null) {
      final months = u == TenureUnit.years ? int.parse(t) * 12 : int.parse(t);
      final input = LoanInput(
        principal: double.parse(a),
        annualRatePercent: double.parse(r),
        tenureMonths: months,
      );
      result = _calculateEmi(input);
      schedule = _generateSchedule(input, result.monthlyEmi);
    }

    return EmiState(
      amount: a,
      rate: r,
      tenure: t,
      unit: u,
      touched: touched,
      amountError: touched.contains(LoanField.amount) ? aErr : null,
      rateError: touched.contains(LoanField.rate) ? rErr : null,
      tenureError: touched.contains(LoanField.tenure) ? tErr : null,
      result: result,
      schedule: schedule,
    );
  }
}
