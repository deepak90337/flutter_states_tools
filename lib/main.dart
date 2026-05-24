import 'package:bloc_pr_all_state/providers/counter_bloc_impl.dart';
import 'package:bloc_pr_all_state/providers/counter_provider_impl.dart';
import 'package:bloc_pr_all_state/providers/counter_riverpod_impl.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum StateEngine { provider, riverpod, bloc }

void main() {
  // --- SELECT YOUR STATE MANAGEMENT HERE ---
  const StateEngine selectedManager = StateEngine.riverpod;
  // ---------------------------------------

  runApp(MyApp(engine: selectedManager));
}

class MyApp extends StatelessWidget {
  final StateEngine engine;
  const MyApp({super.key, required this.engine});

  @override
  Widget build(BuildContext context) {
    Widget appBody;

    // Return the specific Wrapper based on selection
    switch (engine) {
      case StateEngine.provider:
        appBody = const CounterProviderWrapper();
        break;
      case StateEngine.riverpod:
        // Riverpod requires ProviderScope at the top
        return ProviderScope(
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            home: const CounterRiverpodWrapper(),
          ),
        );
      case StateEngine.bloc:
        appBody = const CounterBlocWrapper();
        break;
    }

    return MaterialApp(debugShowCheckedModeBanner: false, home: appBody);
  }
}
