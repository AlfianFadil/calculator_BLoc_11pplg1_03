import 'package:flutter_bloc/flutter_bloc.dart';
import 'calculator_event.dart';
import 'calculator_state.dart';

class CalculatorBloc extends Bloc<CalculatorEvent, CalculatorState> {
  CalculatorBloc() : super(const CalculatorState(0)) {
    on<AddEvent>((event, emit) {
      emit(CalculatorState(event.a + event.b));
    });

    on<SubtractEvent>((event, emit) {
      emit(CalculatorState(event.a - event.b));
    });

    on<MultiplyEvent>((event, emit) {
      emit(CalculatorState(event.a * event.b));
    });

    on<DivideEvent>((event, emit) {
      if (event.b == 0) {
        emit(const CalculatorState(0));
      } else {
        emit(CalculatorState(event.a ~/ event.b));
      }
    });

    on<ResetEvent>((event, emit) {
      emit(const CalculatorState(0));
    });
  }
}
