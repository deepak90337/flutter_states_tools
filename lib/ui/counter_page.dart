// lib/ui/counter_page.dart
import 'package:flutter/material.dart';

class CounterPage extends StatelessWidget {
  final int counterValue;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const CounterPage({
    super.key,
    required this.counterValue,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter App')),
      body: Center(
        child: Text(
          'Count: $counterValue',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: onIncrement,
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            onPressed: onDecrement,
            child: const Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}