import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'counter_provider.dart';

class CounterPage extends ConsumerWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counterState = ref.watch(counterControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Advanced Riverpod")),
      body: Center(
        child: Column(
          children: [
            Container(
              child: counterState.when(
                loading: () => const CircularProgressIndicator(),
                error: (e, _) => Text("Error: $e"),
                data: (value) => Text(
                  value.toString(),
                  style: const TextStyle(fontSize: 48),
                ),
              ),
            ),
            ElevatedButton(
                onPressed: (){
              ref.read(counterControllerProvider.notifier).increment();
            },
                child: const Text("Increment")
            ),
            ElevatedButton(
                onPressed: (){
                  ref.read(counterControllerProvider.notifier).decrement();
                },
                child: const Text("Decrement")
            ),
          ],
        ),
      ),
    );
  }
}
