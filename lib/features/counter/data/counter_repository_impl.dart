import '../domain/counter_repository.dart';

class CounterRepositoryImpl implements CounterRepository {
  @override
  Future<int> fetchInitialValue() async {
    await Future.delayed(const Duration(seconds: 1));
    return 0;
  }

  @override
  Future<int> increment(int value) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return value + 1;
  }

  @override
  Future<int> decrement(int value) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return value - 1;
  }
}
