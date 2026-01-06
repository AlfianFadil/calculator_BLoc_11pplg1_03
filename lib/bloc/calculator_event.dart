abstract class CalculatorEvent {}

class AddEvent extends CalculatorEvent {
  final int a;
  final int b;
  AddEvent(this.a, this.b);
}

class SubtractEvent extends CalculatorEvent {
  final int a;
  final int b;
  SubtractEvent(this.a, this.b);
}

class MultiplyEvent extends CalculatorEvent {
  final int a;
  final int b;
  MultiplyEvent(this.a, this.b);
}

class DivideEvent extends CalculatorEvent {
  final int a;
  final int b;
  DivideEvent(this.a, this.b);
}

class ResetEvent extends CalculatorEvent {}
