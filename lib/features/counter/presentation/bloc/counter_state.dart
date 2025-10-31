import 'package:counter_app/features/counter/domain/entities/counter_entity.dart';


class CounterState {
  final CounterEntity counter;

  const CounterState({required this.counter});

  CounterState copyWith({CounterEntity? counter}) {
    return CounterState(counter: counter ?? this.counter);
  }
}
