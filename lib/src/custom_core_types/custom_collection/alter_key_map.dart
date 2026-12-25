import 'package:flutter/foundation.dart';

class AlterKeyMap<SrcK, RefK, V> {
  AlterKeyMap(this.onReference) : _source = <SrcK, V>{};

  /// 実際に値を保持する Map
  final Map<SrcK, V> _source;

  /// RefK を SrcK に変換する関数
  @protected
  final SrcK? Function(RefK targetRefKey, Iterable<SrcK> currentSrcKeys)
  onReference;

  SrcK? Function(RefK targetRefKey) get getSrcKBy =>
      (RefK targetRefKey) => onReference(targetRefKey, keys);

  // --------------------------------------------------------------------------
  // Operator
  // --------------------------------------------------------------------------

  // 参照は RefK を用いる
  V? operator [](RefK key) {
    return _source[getSrcKBy(key)];
  }

  // 代入は SrcK に対して行う
  void operator []=(SrcK key, V value) {
    _source[key] = value;
  }

  // --------------------------------------------------------------------------
  // getter
  // --------------------------------------------------------------------------

  /// 本体の参照
  @protected
  @nonVirtual
  Map<SrcK, V> get source => _source;

  Iterable<SrcK> get keys => _source.keys;

  Iterable<V> get values => _source.values;

  Iterable<MapEntry<SrcK, V>> get entries => _source.entries;

  int get length => _source.length;

  bool get isEmpty => _source.isEmpty;

  bool get isNotEmpty => _source.isNotEmpty;

  // --------------------------------------------------------------------------
  // 参照メソッド
  // --------------------------------------------------------------------------

  bool containsKey(RefK key) => _source.containsKey(getSrcKBy(key));

  bool containsValue(Object? value) => _source.containsValue(value);

  // --------------------------------------------------------------------------
  // 変更メソッド
  // --------------------------------------------------------------------------

  V? remove(SrcK key) => _source.remove(key);

  void addAll(Map<SrcK, V> addMap) => _source.addAll(addMap);

  V putIfAbsent(SrcK key, V Function() ifAbsent) {
    final nullable = _source[key];

    if (nullable != null) {
      return nullable;
    } else {
      final value = ifAbsent();

      _source[key] = value;

      return value;
    }
  }

  void clear() => _source.clear();

  void addSourceMap(Map<SrcK, V> sourceMap) => _source.addAll(sourceMap);

  void addEntries(Iterable<MapEntry<SrcK, V>> newEntries) {
    for (final entry in newEntries) {
      this[entry.key] = entry.value;
    }
  }

  V update(
      SrcK key,
      V Function(V value) update, {
        required V Function() ifAbsent,
      })
  // 折りたたみ用
  {
    final current = _source[key];
    if (current != null) {
      final updated = update(current);
      _source[key] = updated;
      return updated;
    } else {
      final value = ifAbsent();

      _source[key] = value;

      return value;
    }
  }

  void updateAll(V Function(SrcK key, V value) update) =>
      _source.updateAll(update);

  void removeWhere(bool Function(SrcK key, V value) test) =>
      _source.removeWhere(test);

  // --------------------------------------------------------------------------
  // 変換メソッド
  // --------------------------------------------------------------------------

  Map<K2, V2> map<K2, V2>(
    MapEntry<K2, V2> Function(SrcK key, V value) convert,
  ) => _source.map(convert);
}
