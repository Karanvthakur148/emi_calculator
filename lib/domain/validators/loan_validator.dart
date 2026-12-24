import '../entities/tenure_unit.dart';

class LoanLimits {
  static const double minAmount = 1000;
  static const double maxAmount = 100000000; // 10 crore
  static const double minRate = 0.1;
  static const double maxRate = 50;
  static const int maxTenureYears = 30;
  static const int maxTenureMonths = 360;
}

/// Each method returns an error message, or null when the value is valid.
class LoanValidator {
  const LoanValidator._();

  static String? amount(String raw) {
    final v = raw.trim();
    if (v.isEmpty) return 'Enter loan amount';
    final n = double.tryParse(v);
    if (n == null) return 'Enter a valid number';
    if (n < LoanLimits.minAmount || n > LoanLimits.maxAmount) {
      return 'Amount must be between ₹1,000 and ₹10,00,00,000';
    }
    return null;
  }

  static String? rate(String raw) {
    final v = raw.trim();
    if (v.isEmpty) return 'Enter interest rate';
    final n = double.tryParse(v);
    if (n == null) return 'Enter a valid number';
    if (n < LoanLimits.minRate || n > LoanLimits.maxRate) {
      return 'Rate must be between 0.1% and 50%';
    }
    return null;
  }

  static String? tenure(String raw, TenureUnit unit) {
    final v = raw.trim();
    if (v.isEmpty) return 'Enter tenure';
    final n = int.tryParse(v);
    if (n == null) return 'Enter a whole number';
    final max = unit == TenureUnit.years
        ? LoanLimits.maxTenureYears
        : LoanLimits.maxTenureMonths;
    if (n < 1 || n > max) {
      return 'Tenure must be between 1 and $max ${unit.name}';
    }
    return null;
  }
}
