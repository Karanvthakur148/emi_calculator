import '../entities/loan_input.dart';
import '../entities/schedule_row.dart';

/// Builds the month-by-month amortization table.
/// interest(m)  = openingBalance * monthlyRate
/// principal(m) = EMI - interest(m)
class GenerateSchedule {
  const GenerateSchedule();

  List<ScheduleRow> call(LoanInput input, double emi) {
    final r = input.annualRatePercent / 12 / 100;
    final n = input.tenureMonths;
    var balance = input.principal;
    final rows = <ScheduleRow>[];

    for (var m = 1; m <= n; m++) {
      final interest = balance * r;
      final principalPaid = emi - interest;
      balance -= principalPaid;
      // Remove floating-point residue on the final instalment.
      if (m == n || balance < 0.005) balance = 0;
      rows.add(ScheduleRow(
        month: m,
        principalPaid: principalPaid,
        interestPaid: interest,
        balance: balance,
      ));
    }
    return rows;
  }
}
