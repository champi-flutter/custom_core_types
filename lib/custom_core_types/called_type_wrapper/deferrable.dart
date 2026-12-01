
/// 値の設置を先送りにし、後で設置することを約束するクラス
sealed class Deferrable<T> {
  const Deferrable();

  bool get hasValue;
  T get value;
}

final class Uninitialized<T> extends Deferrable<T> {
  const Uninitialized();

  @override
  bool get hasValue => false;

  @override
  T get value => throw StateError("Value is not initialized");
}

final class Initialized<T> extends Deferrable<T> {
  const Initialized(this.value);

  @override
  final T value;

  @override
  bool get hasValue => true;
}