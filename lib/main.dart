import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/counter/presentation/bloc/counter_bloc.dart';
import 'features/counter/presentation/screens/counter_screen.dart';
import 'features/counter/presentation/screens/increment_screen.dart';
import 'features/counter/presentation/screens/decrement_screen.dart';

void main() {
  runApp(const CounterApp());
}

class CounterApp extends StatefulWidget {
  const CounterApp({super.key});

  @override
  State<CounterApp> createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    CounterScreen(),
    IncrementScreen(),
    DecrementScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterBloc(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          appBar: AppBar(title: const Text('Counter App')),
          body: _screens[_selectedIndex],
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: (index) => setState(() => _selectedIndex = index),
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Counter'),
              BottomNavigationBarItem(icon: Icon(Icons.add), label: 'Increment'),
              BottomNavigationBarItem(icon: Icon(Icons.remove), label: 'Decrement'),
            ],
          ),
        ),
      ),
    );
  }
}
