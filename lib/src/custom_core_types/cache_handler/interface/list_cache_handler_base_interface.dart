

import 'package:custom_core_types/src/custom_core_types/cache_handler/value_type/data_entry.dart';

abstract class ListCacheHandlerBaseInterface<K, I, V> {
  /// 指定 [key] のリストの指定 [index] に [value] を代入する
  ///
  /// ```
  /// _handler.update(
  ///   key: key,// 所属
  ///   valueMap: { // 場所とデータ（識別子と値の組み合わせ）の Map
  ///     0: (id: "識別子0", value: "値0"),
  ///     1: (id: "識別子1", value: "値1"),
  ///     2: (id: "識別子2", value: "値2"),
  ///   }
  /// );
  /// ```
  ///
  Future<void> update({
    required K key,
    required Map<int, DataEntry<I, V>> valueMap,
    List<I>? order,
  });

  /// 複数の [update] を `Map` で指定して呼び出す
  Future<void> updateByMap({
    required Map<K, Map<int, DataEntry<I, V>>> updateInfo,
    Map<K, List<I>?>? orderMap,
  });

  /// 指定 [key] のキャッシュに対応する値がアクセスされたことを伝える
  void notifyAccess({required K key});

  /// 指定 [key] のデータがキャッシュされているかどうか
  bool containsKey(K key);

  /// 指定 [id] のデータがキャッシュされているかどうか
  bool containsId(I id);

  /// キャッシュされている指定 [key] のグループを List で返す
  ///
  /// キャッシュされていない場合は、 `null` をかえす。
  List<V>? getGroup(K key);

  /// キャッシュされている指定 [id] の値を返す
  ///
  /// キャッシュされていない場合は、 `null` をかえす。
  V? getValue(I id);

  /// 現時点でのキャッシュを Map で返す
  Map<K, List<V>> getAll();
}
