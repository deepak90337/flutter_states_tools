// lib/providers/counter_bloc_impl.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../ui/counter_page.dart';

// 1. Events
abstract class CounterEvent {}
class CounterIncrementPressed extends CounterEvent {}
class CounterDecrementPressed extends CounterEvent {}

// 2. Bloc Logic
class CounterBloc extends Bloc<CounterEvent, int> {
  CounterBloc() : super(0) {
    // Register event handlers
    on<CounterIncrementPressed>((event, emit) => emit(state + 1));
    on<CounterDecrementPressed>((event, emit) => emit(state - 1));
  }
}

// 3. Widget Wrapper
class CounterBlocWrapper extends StatelessWidget {
  const CounterBlocWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterBloc(),
      child: const _CounterView(),
    );
  }
}

// 4. View connecting Logic to UI
class _CounterView extends StatelessWidget {
  const _CounterView();

  @override
  Widget build(BuildContext context) {
    return CounterPage(
      // BlocBuilder handles the listening
      counterValue: context.watch<CounterBloc>().state,
      onIncrement: () => context.read<CounterBloc>().add(CounterIncrementPressed()),
      onDecrement: () => context.read<CounterBloc>().add(CounterDecrementPressed()),
    );
  }
}