
import 'package:custom_core_types/src/custom_core_types/cache_handler/base_cache/base_cache.dart';
import 'package:custom_core_types/src/custom_core_types/cache_handler/base_cache/base_cache_entry.dart';
import 'package:custom_core_types/src/custom_core_types/cache_handler/value_type/value_map.dart';
import 'package:custom_core_types/src/extended_core/map_options.dart';
import 'package:flutter/foundation.dart';

/// いくつかのリストとして値を管理するキャッシュ
///
/// key （[K]）でリストを識別し、その index （0, 1, 2, ...）にエントリ（[Ent]）の
/// ID （[I]）が配置される。
abstract class BaseListCache<
K,
I,
V,
Ent extends BaseCacheEntry<V>,
C extends BaseCache<I, V, Ent>
> {
  BaseListCache(this._cache);

  /// key でグループ化されたキャッシュエントリを示す識別子のハッシュマップ
  final Map<K, List<I>> _group = {};

  List<I> _currentIdListAt(K key) => _group.nonNull(key);

  /// 個別のデータのハッシュマップ
  final C _cache;

  /// [_cache] へのアクセス
  ///
  /// このクラスと継承先のみアクセス可能。
  @protected
  C get cache => _cache;

  // Ent _entryAt(I id) => _identifier.nonNull(id);

  // /// 指定 [key] の値にアクセスした際のコールバック
  // Future<bool> _onGroupAccess(K key) => _currentIdListAt(
  //   key,
  // ).map<Ent>((I id) => _entryAt(id)).toList().onAnyAccess();

  /// 指定識別子に対応する value の値をセットするプライベートメソッド
  @protected
  void _setValue({required I id, required V value}) => _cache[id] = value;

  // todo [_group] の情報へのアクセス
  @nonVirtual
  int get length => _group.length;

  @nonVirtual
  bool get isEmpty => _group.isEmpty;

  @nonVirtual
  bool get isNotEmpty => _group.isNotEmpty;

  bool containsKey(K key) => _group.containsKey(key);

  bool containsId(I id)=> _cache.containsKey(id);

  /// ストレージの参照
  @nonVirtual
  @protected
  Map<K, List<I>> get group => _group;

  // /// [_group] から指定項目を削除する
  // @nonVirtual
  // @protected
  // void removeAt(K key) => _group.remove(key);

  /// [id] を指定して、対応する値を返す
  @nonVirtual
  V? getValue(I id) => _cache[id];

  /// key を指定して、対応する値のリストを返す
  @nonVirtual
  List<V> getValuesOf(K key) => _currentIdListAt(key).map((I id) {
    final V? value = _cache[id];
    if (value == null) {
      throw Exception("[BaseListCacheHandler] groupに存在するIDに対応するキャッシュが存在しません。");
    }
    return value;
  }).toList();

  /// 指定 [key] に対応する値のグループを、`List<Ent>` で参照する
  List<Ent> getEntries(K key) {
    final List<V> valueList = getValuesOf(key);
    return valueList.map((V value) => createEntry(value)).toList();
  }

  // region updateByList
  // /// 指定 [key] に対応する値を全て更新する
  // @nonVirtual
  // void updateByList({required K key, required List<V> valueList}) {
  //   final currentIdList = _currentIdListAt(key);
  //   assert(
  //   valueList.length == currentIdList.length,
  //   "[BaseListCache.updateByByList] 要素数が異なります。",
  //   );
  //   int index = -1;
  //   for (I id in currentIdList) {
  //     index++;
  //     _setValue(id: id, value: valueList[index]);
  //   }
  // }
  // endregion

  /// key を指定して、そのリストの index に対応する値をセットする
  ///
  /// [order] で ID の順番を指定する。
  ///
  /// [onAddEntry] が呼ばれる。
  @nonVirtual
  void _add({
    required K key,
    required ValueMap<I, V> valueAddMap,
    required List<I>? order,
  })
  // 折りたたみ用
  {
    // すでに存在するIDがある場合
    final Iterable<I> idsOfExistedCache = valueAddMap.ids.where((id) => containsId(id));

    // キャッシュにデータを加える
    for (final entry in valueAddMap.entries) {
      _setValue(id: entry.id, value: entry.value);
    }

    // グルーピング
    // 順番が指定されている場合
    if (order != null) {
      final bool isOrderValid =
          order.every((I ordered) => valueAddMap.ids.contains(ordered)) &&
              order.length == (_currentIdListAt(key).length + valueAddMap.ids.length);
      if (isOrderValid) {
        _group[key] = order;
        return;
      } else {
        _group.addAllNullable(key: key, valueList: valueAddMap.ids);
        throw Exception("[BaseListCache.add] order が無効です。");
      }
    }
    // 順番が指定されていないが、識別子が整数の場合は昇順にする
    else if (I is int) {
      final idList = [...valueAddMap.ids]..sort();
      // idsOfExistedCache　に含まれる ID を除去
      idList.removeWhere((I id) => idsOfExistedCache.contains(id));
      _group.addAllNullable(key: key, valueList: idList);
      _group[key]!.sort();
    }
    // その他
    else {
      final idList = [...valueAddMap.ids];
      // idsOfExistedCache　に含まれる ID を除去
      idList.removeWhere((I id) => idsOfExistedCache.contains(id));
      _group.addAllNullable(key: key, valueList: valueAddMap.ids);
    }
  }

  @protected
  void moveTo(K key, {required List<I> orderedId}) => throw UnsupportedError("このキャッシュではグループ間での移動はサポートされていません");

  /// 指定 key のキャッシュを削除する
  List<I> remove(K key) {
    final List<I>? removedIds = _group.remove(key);
    final List<I> result = [];
    if (removedIds != null) {
      for (final removedId in removedIds) {
        _cache.removeAt(removedId);
        result.add(removedId);
      }
    }
    return result;
  }

  /// 指定 [key] のリストの指定 [index] に [value] を代入する
  ///
  /// ```
  /// _handler.update(
  ///   key: key,// 所属
  ///   valueMap: ［ // 場所とデータ（識別子と値の組み合わせ）の Map
  ///     (id: "識別子0", value: "値0"),
  ///     (id: "識別子1", value: "値1"),
  ///     (id: "識別子2", value: "値2"),
  ///   ］
  /// );
  /// ```
  ///
  Future<void> update({
    required K key,
    required ValueMap<I, V> valueUpdateMap,
    List<I>? order,
  })
  // 折りたたみ用
  async {
    // _add を起動するための Map
    final ValueMap<I, V> valueAddMap = ValueMap.init();
    // moveTo を起動するための List
    final List<I> idListForMove = [];
    // 指定された入力値の組み合わせだけ繰り返す
    for (final valueUpdateEntry in valueUpdateMap.entries) {
      // 識別子
      final I updatedId = valueUpdateEntry.id;
      // 入力値
      final V updatedValue = valueUpdateEntry.value;

      // 指定 key のグループの中に「対象（updatedId を key とするキャッシュ）」がある場合
      if(_currentIdListAt(key).contains(updatedId)){
        // _cache の中の updatedId に対応する value に updatedValue を当てはめる
        _setValue(id: updatedId, value: updatedValue);
      }
      // _cache の中の別のグループに「対象」がある場合
      else if (_cache.containsKey(updatedId)) {
        // _cache の中の updatedId に対応する value に updatedValue を当てはめる
        _setValue(id: updatedId, value: updatedValue);
        // あとで moveTo を起動する（FloatingListCache でないとエラーになる）
        idListForMove.add(updatedId);
      }
      // _cache の中に「対象」がない場合
      else {
        valueAddMap.add((id: updatedId, value: updatedValue));
      }
    }
    _add(key: key, valueAddMap: valueAddMap, order: order);
    moveTo(key, orderedId: idListForMove);
  }

  /// 指定 [key] のデータにアクセスされたことを伝える
  void notifyAccess({required K key}) {
    // 指定 key に含まれるすべてのキャッシュにアクセスを知らせる
    final targetGroup = _group[key];
    if(targetGroup != null) {
      for(final I id in targetGroup){
        _cache.notifyAccess(key: id);
      }
    }
  }

  /// 全データを純粋な `Map<K, List<V>>` の形
  ///
  /// fixme O(n^2)
  @nonVirtual
  Map<K, List<V>> get base => _group.map<K, List<V>>((K key, _) {
    final List<V> resultList = getValuesOf(key);
    return MapEntry(key, resultList);
  });

  // todo 継承先で override するメソッド
  /// キャッシュの枠を追加するときのコールバック
  @protected
  @visibleForOverriding
  void onAddEntry(K key);

  /// key に対応する独自のキャッシュエントリのインスタンスをつくるファクトリメソッド
  ///
  /// 独自のエントリのコンストラクタを返す。
  @protected
  @visibleForOverriding
  Ent createEntry(V value);
}

// /// [BaseCacheEntry] をリストで扱うための拡張メソッド
// extension AccessEntryList<V, Ent extends BaseCacheEntry<V>> on Iterable<Ent> {
//   Future<bool> onAnyAccess() async {
//     bool result = true;
//     forEach((Ent ent) => result = ent.onAccess());
//     return result;
//   }
// }
