# Loan EMI Calculator (Flutter · BLoC · Clean Architecture)

Enter loan amount, annual interest rate and tenure (years or months) and get the
**monthly EMI**, **total interest** and **total payment** instantly, with input validation.
Also shows a **principal vs interest donut chart** and a collapsible **amortization schedule**.

## Run

```bash
flutter create . --platforms web,android,ios   # generates platform folders (one time)
flutter pub get
flutter run -d chrome        # web
flutter test                 # unit tests
```

Build for web: `flutter build web --release`

## Formula

```
EMI = P · r · (1 + r)^n / ((1 + r)^n − 1)
P = principal, r = annual rate / 12 / 100, n = tenure in months
Total payment = EMI · n,  Total interest = Total payment − P
```
If rate is 0, EMI = P / n.

## Amortization schedule

For each month: `interest = openingBalance × r`, `principal = EMI − interest`,
`closingBalance = openingBalance − principal`. The final balance is forced to 0 to remove
floating-point residue. Tests check that principal parts sum to the loan amount and interest
parts sum to total interest.

## Validation

| Field  | Rule                                   |
|--------|----------------------------------------|
| Amount | required, ₹1,000 – ₹10,00,00,000       |
| Rate   | required, 0.1% – 50% per year          |
| Tenure | required, whole number, 1–30 yrs / 1–360 months |

Errors appear only after a field is touched. The result card shows only when all inputs are valid.

## Architecture

```
lib/
├── domain/                 # pure Dart, no Flutter imports
│   ├── entities/           # LoanInput, EmiResult, ScheduleRow, TenureUnit
│   ├── usecases/           # CalculateEmi, GenerateSchedule
│   └── validators/         # LoanValidator + LoanLimits
├── presentation/
│   ├── bloc/               # EmiBloc, events, state
│   ├── pages/              # EmiPage
│   └── widgets/            # InputsCard, ResultCard, BreakupChart, ScheduleCard
└── main.dart               # composition root (DI)
```

- **Domain** holds all business rules and knows nothing about UI or BLoC.
- **BLoC** converts user events into validated state and calls the use case.
- **UI** only renders `EmiState` and dispatches events.
- No data layer: there is no API or storage here, so a repository would be dead code.
  If rates or history came from a backend, add `data/` (models, datasource, repository impl)
  and a repository interface in `domain/`.

## Decisions / trade-offs

- Live calculation on every keystroke (no "Calculate" button) for faster feedback.
- Validation lives in the domain so it is reusable and unit-tested without widgets.
- The donut chart is a small `CustomPainter` instead of a chart package: fewer dependencies, easy to explain.
- Plain doubles are used; for real money handling use integer paise or a decimal type.
