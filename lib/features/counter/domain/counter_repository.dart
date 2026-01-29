abstract class CounterRepository {
  Future<int> fetchInitialValue();
  Future<int> increment(int value);
  Future<int> decrement(int value);
}
