import 'package:custom_core_types/src/calculator/comparator/int_value_comparator.dart';
import 'package:meta/meta.dart';

@immutable
abstract class AllowedInt implements Comparable<AllowedInt> {
  @protected
  final int value;

  AllowedInt(
      int value, {
        required Set<int> allowedValues,
      }) : value = _setValidatedIntValue(value, allowedValues);

  static int _setValidatedIntValue(int value, Set<int> allowedValues) {
    if (!value.matchesAny(allowedValues)) {
      throw ArgumentError.value(
        value,
        "value",
        "Value must be one of $allowedValues",
      );
    }

    return value;
  }

  @override
  int compareTo(AllowedInt other) => value.compareTo(other.value);

  @override
  bool operator ==(Object other) =>
      other is AllowedInt && value == other.value;

  bool operator <(int other) => value < other;
  bool operator >(int other) => value > other;
  bool operator <=(int other) => value <= other;
  bool operator >=(int other) => value >= other;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value.toString();
}