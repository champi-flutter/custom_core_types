

import 'package:flutter/foundation.dart';

@immutable
abstract class RangedInt{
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
  String toString() => value.toString();
}