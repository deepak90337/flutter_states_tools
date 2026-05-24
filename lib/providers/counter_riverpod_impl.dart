import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../ui/counter_page.dart';

// 1. Define the Notifier (The Logic)
class CounterRiverpod extends Notifier<int> {
  @override
  int build(){
    return 0; //initial state
  }

  void increment() => state++;
  void decrement() => state--;
}

// 2. Define the Provider (The Global Access Point)
// We use .notifier to expose the methods, and watch the provider itself for the value
final counterProvider = NotifierProvider<CounterRiverpod,int>(CounterRiverpod.new);

// 3. Widget Wrapper
class CounterRiverpodWrapper extends ConsumerWidget {
  const CounterRiverpodWrapper({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the state
    final count = ref.watch(counterProvider);

    return CounterPage(
      counterValue: count,
      // Access the notifier methods using .notifier
      onIncrement: () => ref.read(counterProvider.notifier).increment(),
      onDecrement: () => ref.read(counterProvider.notifier).decrement(),
    );
  }
}