part of 'emi_bloc.dart';

sealed class EmiEvent extends Equatable {
  const EmiEvent();
  @override
  List<Object?> get props => [];
}

class AmountChanged extends EmiEvent {
  final String value;
  const AmountChanged(this.value);
  @override
  List<Object?> get props => [value];
}

class RateChanged extends EmiEvent {
  final String value;
  const RateChanged(this.value);
  @override
  List<Object?> get props => [value];
}

class TenureChanged extends EmiEvent {
  final String value;
  const TenureChanged(this.value);
  @override
  List<Object?> get props => [value];
}

class TenureUnitChanged extends EmiEvent {
  final TenureUnit unit;
  const TenureUnitChanged(this.unit);
  @override
  List<Object?> get props => [unit];
}
