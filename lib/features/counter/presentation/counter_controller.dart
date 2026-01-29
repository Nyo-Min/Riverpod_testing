import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/counter_repository.dart';

class CounterController extends StateNotifier<AsyncValue<int>> {
  final CounterRepository repository;

  CounterController(this.repository)
      : super(const AsyncValue.loading()) {
    _loadInitial();
  }

  Future<void> _loadInitial() async {
    try {
      final value = await repository.fetchInitialValue();
      state = AsyncValue.data(value);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> increment() async {
    final current = state.value ?? 0;

    state = const AsyncValue.loading();

    try {
      final newValue = await repository.increment(current);
      state = AsyncValue.data(newValue);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> decrement() async {
    final current = state.value ?? 0;

    state = const AsyncValue.loading();

    try {
      final newValue = await repository.decrement(current);
      state = AsyncValue.data(newValue);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
