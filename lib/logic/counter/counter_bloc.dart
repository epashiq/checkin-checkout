import 'package:bloc_test/logic/counter/counter_event.dart';
import 'package:bloc_test/logic/counter/counter_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(CounterState.initial()) {
    on<Increment>((event, emit) {
      emit(state.copyWith(counter: state.counter + 1));
    });

    on<Decrement>((event, emit) {
      emit(state.copyWith(counter: state.counter - 1));
    });

    on<Reset>((event, emit) {
      emit(state.copyWith(counter: 0));
    });
  }
}
