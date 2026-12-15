


import 'package:custom_core_types/src/custom_core_types/cache_handler/interface/list_cache_handler_base_interface.dart';

abstract class FloatingListCacheHandlerBaseInterface<K, I, V>
    extends ListCacheHandlerBaseInterface<K, I, V> {
  /// ID で指定したエントリを、[key] に移動する
  ///
  /// fixme 計算量多め（最大 O(n^2） <= 数個の ID ならほぼ O(n)）
  void moveTo(K key, {required List<I> orderedId});
}