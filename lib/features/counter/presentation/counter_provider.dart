import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/counter_repository_impl.dart';
import '../domain/counter_repository.dart';
import 'counter_controller.dart';

// Repository provider
final counterRepositoryProvider = Provider<CounterRepository>(
      (ref) => CounterRepositoryImpl(),
);

// Controller provider
final counterControllerProvider =
StateNotifierProvider<CounterController, AsyncValue<int>>(
      (ref) {
    final repo = ref.watch(counterRepositoryProvider);
    return CounterController(repo);
  },
);
