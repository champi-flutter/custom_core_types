import 'package:flutter/foundation.dart';

class AlterKeyMap<SrcK, OprK, V> {
  AlterKeyMap(this.onOperated) : _source = <SrcK, V>{};

  /// 実際に値を保持する Map
  final Map<SrcK, V> _source;

  /// OprK を SrcK に変換する関数
  @protected
  final SrcK Function(OprK targetOprKey, Iterable<SrcK> currentSrcKeys)
  onOperated;

  SrcK Function(OprK targetOprKey) get getSrcKBy =>
      (OprK targetOprKey) => onOperated(targetOprKey, keys);

  // --------------------------------------------------------------------------
  // Operator
  // --------------------------------------------------------------------------

  V? operator [](OprK key) {
    return _source[getSrcKBy(key)];
  }

  void operator []=(OprK key, V value) {
    final sourceKey = getSrcKBy(key);

    _source[sourceKey] = value;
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

  bool containsKey(OprK key) => _source.containsKey(getSrcKBy(key));

  bool containsValue(Object? value) => _source.containsValue(value);

  // --------------------------------------------------------------------------
  // OperationKey 指定変更メソッド
  // --------------------------------------------------------------------------

  V? remove(OprK key) => _source.remove(getSrcKBy(key));

  void addAll(Map<OprK, V> addMap) {
    for (final operationMapEntry in addMap.entries) {
      final key = getSrcKBy(operationMapEntry.key);
      _source[key] = operationMapEntry.value;
    }
  }

  V putIfAbsent(OprK key, V Function() ifAbsent) {
    final sourceKey = getSrcKBy(key);

    if (_source.containsKey(sourceKey)) {
      return _source[sourceKey] as V;
    }

    final value = ifAbsent();

    _source[sourceKey] = value;
    // _operatorKeys[sourceKey] = key;

    return value;
  }

  V update(
    OprK key,
    V Function(V value) update, {
    required V Function() ifAbsent,
  })
  // 折りたたみ用
  {
    final sourceKey = getSrcKBy(key);

    if (_source.containsKey(sourceKey)) {
      final value = update(_source[sourceKey] as V);
      _source[sourceKey] = value;
      return value;
    }

    final value = ifAbsent();

    _source[sourceKey] = value;
    // _operatorKeys[sourceKey] = key;

    return value;
  }

  // --------------------------------------------------------------------------
  // SourceKey 指定変更メソッド
  // --------------------------------------------------------------------------

  void clear() => _source.clear();

  void addSourceMap(Map<SrcK, V> sourceMap) => _source.addAll(sourceMap);

  void addEntries(Iterable<MapEntry<OprK, V>> newEntries) {
    for (final entry in newEntries) {
      this[entry.key] = entry.value;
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
