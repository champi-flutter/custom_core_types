

import 'package:flutter/foundation.dart';

abstract class RangedInt implements Comparable<RangedInt>{
  @protected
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

  @override
  bool operator ==(Object other) =>
      other is RangedInt && value == other.value;

  bool operator <(int other) => value < other;
  bool operator >(int other) => value > other;
  bool operator <=(int other) => value <= other;
  bool operator >=(int other) => value >= other;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value.toString();
}