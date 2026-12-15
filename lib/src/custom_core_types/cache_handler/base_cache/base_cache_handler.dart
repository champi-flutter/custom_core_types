import 'package:custom_core_types/src/custom_core_types/cache_handler/base_cache/base_cache.dart';
import 'package:custom_core_types/src/custom_core_types/cache_handler/base_cache/base_cache_entry.dart';
import 'package:custom_core_types/src/custom_core_types/cache_handler/interface/cache_handler_base_interface.dart';
import 'package:flutter/foundation.dart';

/// キャッシュの更新および出力を扱うハンドラの抽象基底クラス
///
/// 継承先に対応するキャッシュクラス（[BaseCache] を継承）のコンストラクタを
/// イニシャライザで呼び出す。
/// ```
/// abstract class SuperCacheHandler<K, V>
///   extends BaseCacheHandler<K, V, SuperCache<K, V>> {
///   SuperCacheHandler()
///     : super(SuperCache<K, V>());
/// }
/// ```
///
abstract class BaseCacheHandler<
  K,
  V,
  C extends BaseCache<K, V, BaseCacheEntry<V>>
> implements CacheHandlerBaseInterface<K, V>{
  /// 内部で利用するキャッシュデータ構造
  ///
  /// 継承先に対応するキャッシュクラス（[BaseCache] を継承）のコンストラクタを
  /// イニシャライザで呼び出す。
  ///
  /// ```
  /// abstract class SuperCacheHandler<K, V>
  ///   extends BaseCacheHandler<K, V, SuperCache<K, V>> {
  ///   SuperCacheHandler()
  ///     : super(SuperCache<K, V>());
  /// }
  /// ```
  final C _cache;

  /// [_cache] へのアクセス
  ///
  /// このクラスと継承先のみアクセス可能。
  @protected
  C get cache => _cache;

  BaseCacheHandler(this._cache);

  /// キャッシュを更新し、出力処理を呼び出す統一フロー
  ///
  /// key（[dataMap.keys]）に対応する値を [dataMap.values] に更新する。
  ///
  /// 反映の完了まで待ちたい場合は、`await` をつけるとよい。
  @override
  Future<void> update(Map<K, V> dataMap) async {
    for (final entry in dataMap.entries) {
      _cache[entry.key] = entry.value;
    }
    await output(_cache.base);
  }

  /// 指定 [key] のデータにアクセスされたことを伝える
  @override
  void notifyAccess({required K key})=> _cache.notifyAccess(key: key);

  /// 指定 [key] のデータがキャッシュされているかどうか
  @override
  bool containsKey(K key) => _cache.containsKey(key);

  /// 更新後の状態を出力する抽象メソッド（継承先で実装）
  @protected
  @visibleForOverriding
  Future<void> output(Map<K, V> dataMap);

  /// キャッシュされている指定 [key] の値を返す
  ///
  /// キャッシュされていない場合は、 `null` をかえす。
  @override
  V? getAt(K key)=>_cache[key];

  /// 現時点でのキャッシュを Map で返す
  @override
  Map<K, V> getAll()=> _cache.base;
}
