


import 'package:custom_core_types/src/custom_core_types/cache_handler/evicting_cache/lfu/lfu_cache.dart';
import 'package:custom_core_types/src/custom_core_types/cache_handler/evicting_cache/lfu/lfu_cache_entry.dart';
import 'package:custom_core_types/src/custom_core_types/cache_handler/list_cache_handler/evicting_list_cache/evicting_list_cache.dart';

/// 使用頻度の低いキャッシュから削除していくキャッシュ
///  - [capacity]: キャッシュの最大容量
class LfuListCache<K, I, V> extends EvictingListCache<K, I, V, LfuCacheEntry<V>, LfuCache<I, V>>{
  LfuListCache({required super.capacity}): super(LfuCache(capacity: capacity));

  /// 削除対象決定ロジック
  ///
  /// key に対応するグループごとが対象。
  ///
  ///  - 最大容量超過時にどのグループを削除するかを決める。
  ///  - 対応する key を返す。
  @override
  K specifyToEvict() {
    late K result;
    int currentMinFreq = double.maxFinite.toInt(); // ♾️
    // 全キャッシュを探索
    for(final targetKey in group.keys){
      // targetKey に含まれるキャッシュのリストをエントリ型で参照する
      final List<LfuCacheEntry<V>> targetEntList = getEntries(targetKey);
      // そのリスト全体の frequency を取得する
      final int freq = targetEntList.freqOfList;
      // currentMinFreq の初期値は無限なので必ず一回は回る
      if(freq < currentMinFreq){
        currentMinFreq = freq;
        result = targetKey;
      }
    }
    return result;
  }

  /// [LfuCacheEntry] を提供するファクトリメソッド
  @override
  LfuCacheEntry<V> createEntry(V value) => LfuCacheEntry(value);
}

/// [LfuCacheEntry] をリストで扱うための拡張メソッド
extension EvictionLfuList<V> on Iterable<LfuCacheEntry<V>>{
  /// [LfuListCache] の key 単位でのアクセス頻度
  int get freqOfList{
    int result = 0;
    forEach((entry)=>result + entry.frequency);
    return result;
  }
}