// lib/providers/counter_provider_impl.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../ui/counter_page.dart';

// 1. Logic Class
class CounterNotifier extends ChangeNotifier {
  int _count = 0;
  int get count => _count;

  void increment() {
    _count++;
    notifyListeners();
  }

  void decrement() {
    _count--;
    notifyListeners();
  }
}

// 2. Widget Wrapper
class CounterProviderWrapper extends StatelessWidget {
  const CounterProviderWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    // Inject the Logic
    return ChangeNotifierProvider(
      create: (_) => CounterNotifier(),
      child: const _CounterView(),
    );
  }
}

// 3. View connecting Logic to UI
class _CounterView extends StatelessWidget {
  const _CounterView();

  @override
  Widget build(BuildContext context) {
    final notifier = context.watch<CounterNotifier>();

    return CounterPage(
      counterValue: notifier.count,
      onIncrement: notifier.increment,
      onDecrement: notifier.decrement,
    );
  }
}