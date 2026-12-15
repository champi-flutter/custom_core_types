


import 'package:custom_core_types/src/custom_core_types/cache_handler/evicting_cache/lfu/lfu_cache.dart';
import 'package:custom_core_types/src/custom_core_types/cache_handler/evicting_cache/lfu/lfu_cache_entry.dart';
import 'package:custom_core_types/src/custom_core_types/cache_handler/list_cache_handler/base_list_cache/base_list_cache_handler.dart';
import 'package:custom_core_types/src/custom_core_types/cache_handler/list_cache_handler/evicting_list_cache/lfu/lfu_list_cache.dart';

/// LFU のキャッシュハンドラ
///
/// ジェネリクスに識別子とデータの型を指定する。
///
/// ```
/// /// 識別子の型が `int` 、データの型が `SampleData` の場合
/// abstract class SampleListCacheHandler
///     extends LfuListCacheHandler<int, SampleData> {
///   /// `super.capacity` を親に渡すための内部的なコンストラクタ
///   /// （抽象クラスなので呼び出し不可）
///   SampleListCacheHandler({required super.capacity});
/// }
/// ```
///
/// このクラスを継承して、[output] に、キャッシュ更新時の反映処理を記述する。
abstract class LfuListCacheHandler<K, I, V>
    extends BaseListCacheHandler<K, I, V, LfuCacheEntry<V>, LfuCache<I, V>, LfuListCache<K, I, V>> {

  LfuListCacheHandler({required int capacity})
      : super(LfuListCache<K, I, V>(capacity: capacity));
}