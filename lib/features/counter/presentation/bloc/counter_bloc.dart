import 'package:counter_app/features/counter/domain/entities/counter_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'counter_event.dart';
import 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(const CounterState(counter: CounterEntity(0))) {
    on<IncrementEvent>((event, emit) {
      final newValue = state.counter.value + 1;
      emit(state.copyWith(counter: CounterEntity(newValue)));
    });

    on<DecrementEvent>((event, emit) {
      final newValue = state.counter.value - 1;
      emit(state.copyWith(counter: CounterEntity(newValue)));
    });
  }
}
