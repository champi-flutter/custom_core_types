

abstract class RangedInt implements Comparable<RangedInt>{
  final int value;

  RangedInt(
      int value, {
        required int min,
        required int max,
      }) : value = _setValidatedIntValue(value, min, max);

  static int _setValidatedIntValue(int value, int min, int max) {
    if (min > max) {
      throw ArgumentError("min must be <= max");
    }

    if (value < min || value > max) {
      throw RangeError.range(value, min, max);
    }

    return value;
  }

  @override
  int compareTo(RangedInt other) => value.compareTo(other.value);

  bool operator <(int other) => value < other;
  bool operator >(int other) => value > other;
  bool operator <=(int other) => value <= other;
  bool operator >=(int other) => value >= other;

  @override
  String toString() => value.toString();
}