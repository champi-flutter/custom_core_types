import 'package:custom_core_types/src/calculator/comparator/int_value_comparator.dart';
import 'package:meta/meta.dart';

@immutable
abstract class AllowedInt{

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
  String toString() => value.toString();
}