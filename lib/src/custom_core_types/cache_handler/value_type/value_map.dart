
import 'package:custom_core_types/src/custom_core_types/custom_collection/identified_map.dart';

typedef _ValueMapInputEntry<I, V> = ({I id, V value});

class ValueMap<I, V> extends IdentifiedMap<I, V>{
  
  ValueMap(Iterable<({I id, V value})> inputEntries): super.fromEntryRecord(inputEntries);
  
  ValueMap.init({super.firstEntry}) : super.init();
  ValueMap.fromMap(super.map) : super.fromMap();
  ValueMap.of(super.other) : super.of();
  ValueMap.unmodifiable(super.other) : super.unmodifiable();
}