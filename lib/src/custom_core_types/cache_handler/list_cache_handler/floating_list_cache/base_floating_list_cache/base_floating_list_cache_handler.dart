


import 'package:custom_core_types/src/custom_core_types/cache_handler/base_cache/base_cache.dart';
import 'package:custom_core_types/src/custom_core_types/cache_handler/base_cache/base_cache_entry.dart';
import 'package:custom_core_types/src/custom_core_types/cache_handler/list_cache_handler/base_list_cache/base_list_cache_handler.dart';
import 'package:custom_core_types/src/custom_core_types/cache_handler/list_cache_handler/floating_list_cache/base_floating_list_cache/base_floating_list_cache.dart';

/// [BaseListCacheHandler] に [BaseFloatingListCache] の機能を付与したハンドラの
/// 基底クラス
///
/// 付与機能
///  - [moveTo]: 指定ID（リストで複数選択可）を、指定の key（第1引数）に移動する
///
abstract class BaseFloatingListCacheHandler<
  K,
  I,
  V,
  Ent extends BaseCacheEntry<V>,
  C extends BaseCache<I, V, Ent>,
  M extends BaseFloatingListCache<K, I, V, Ent, C>
>
    extends BaseListCacheHandler<K, I, V, Ent, C, M> {
  BaseFloatingListCacheHandler(super.cacheMap);

  /// ID で指定したエントリを、[key] に移動する
  ///
  /// fixme 計算量多め（最大 O(n^2） <= 数個の ID ならほぼ O(n)）
  void moveTo(K key, {required List<I> orderedId}) =>
      cacheMap.moveTo(key, orderedId: orderedId);
}
