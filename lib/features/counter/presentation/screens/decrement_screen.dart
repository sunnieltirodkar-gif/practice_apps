import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/counter_bloc.dart';
import '../bloc/counter_event.dart';

class DecrementScreen extends StatelessWidget {
  const DecrementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () {
          context.read<CounterBloc>().add(DecrementEvent());
        },
        child: const Text('Decrement'),
      ),
    );
  }
}
