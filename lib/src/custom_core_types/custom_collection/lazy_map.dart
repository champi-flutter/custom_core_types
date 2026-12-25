import 'dart:collection';

import 'package:custom_core_types/src/custom_core_types/custom_collection/alter_key_map.dart';
import 'package:flutter/foundation.dart';

/// 新しい key にアクセスした際に、取得処理（[onNewAccess]）を走らせる Map
class LazyMap<K, V> extends MapBase<K, V> {
  LazyMap({
    Map<K, V>? initialData,
    required this.onAnyAccess,
    required this.onNewAccess,
    required this.placeholder,
  }) : _source = Map<K, V>.of(initialData ?? {});

  /// 本体
  final Map<K, V> _source;

  /// 本体の参照
  ///
  /// 継承した場合に、継承先の中でのみ参照可能
  @protected
  @nonVirtual
  Map<K, V> get source => _source;

  /// まだ値の入っていない key にアクセスされたときのコールバック
  @protected
  final void Function(K key) onNewAccess;

  /// 各 key にアクセスされたときの毎回のコールバック
  @protected
  final void Function(K key)? onAnyAccess;

  /// [onAccessWithNew] が呼ばれている間に入れる仮データ
  @protected
  final V Function(K key) placeholder;

  /// 現在、値が保持されている key の集合を取得する
  Set<K> get activeKeys => _source.keys.toSet();

  @override
  V operator [](Object? key) {
    if (key is K) {
      if(onAnyAccess != null) {
        onAnyAccess!(key);
      }
      final V? value = _source[key];
      // まだ登録されていない key にアクセスされた場合
      if (value == null) {
        onNewAccess(key);
        // 2026/11/07 修正: 新規 key アクセス時に、_source に placeholder を入れる
        final ph = placeholder(key);
        _source[key] = ph;
        return ph;
      }
      // すでに値がある場合はそれを返す
      else {
        return value;
      }
    } else {
      throw Exception("key が不適当です");
    }
  }

  @override
  void operator []=(K key, V value) {
    _source[key] = value;
  }

  @override
  void clear() => _source.clear();

  @override
  Iterable<K> get keys => _source.keys;

  @override
  V? remove(Object? key) => _source.remove(key);

  /// 自身の一部を更新して、複製した [LazyMap] の新しい枠を返すメソッド
  LazyMap<K, V> copyWith(K key, V value) {
    final newMap = Map<K, V>.of(_source)..[key] = value;
    return LazyMap(
      initialData: newMap,
      onAnyAccess: onAnyAccess,
      onNewAccess: onNewAccess,
      placeholder: placeholder,
    );
  }

  /// 自身を更新して、複製した [LazyMap] の新しい枠を返すメソッド
  LazyMap<K, V> copyAs(Map<K, V> newMap) => LazyMap(
    initialData: newMap,
    onAnyAccess: onAnyAccess,
    onNewAccess: onNewAccess,
    placeholder: placeholder,
  );
}

/// 新しい key にアクセスした際に、取得処理（[onNewAccess]）を走らせる AlterKeyMap
class AlterKeyLazyMap<SrcK, RefK, V>
    extends AlterKeyMap<SrcK, RefK, V> {
  AlterKeyLazyMap({
    required SrcK? Function(RefK targetRefKey, Iterable<SrcK> currentSrcKeys)
    onReference,
        Map<SrcK, V>? initialData,
        required this.onAnyAccess,
        required this.onNewAccess,
        required this.placeholder,
      }) : super(onReference){
    if (initialData != null) {
      addSourceMap(initialData);
    }
  }

  /// まだ値の入っていない key にアクセスされたときのコールバック
  @protected
  final void Function(RefK key) onNewAccess;

  /// 各 [SrcK] にアクセスされたときの毎回のコールバック
  @protected
  final void Function(SrcK key)? onAnyAccess;

  /// 新規 key アクセス時に入れる仮データ
  @protected
  final V Function(RefK key) placeholder;

  // --------------------------------------------------------------------------
  // Operator
  // --------------------------------------------------------------------------

  /// [getSrcKBy] で [SrcK] が見つからなかった場合に、その [SrcK] が取得処理中であること
  /// を認識するためのリスト
  ///
  /// （取得中の参照で毎回 onNewAccess が回らないようにする。）
  final List<RefK> _retrieving = [];

  @override
  V operator [](RefK key) {

    final sourceKey = getSrcKBy(key);

    // onReference で SrcK が見つからなかった場合
    if(sourceKey == null){
      // 取得中の参照で毎回 onNewAccess が回らないようにする
      if(!_retrieving.contains(key)){
        _retrieving.add(key);
        onNewAccess(key);
      }
      return placeholder(key);
    }
    // 対象 SrcK が見つかった場合
    else {
      // 一時リストにある場合は消す
      _retrieving.remove(key);
      // 対象 sourceKey へのアクセス時のコールバックを呼ぶ
      onAnyAccess?.call(sourceKey);

      final value = source[sourceKey];
      // まだ登録されていない key にアクセスされた場合
      if (value == null) {
        onNewAccess(key);

        final ph = placeholder(key);
        source[sourceKey] = ph;

        return ph;
      }
      // すでに値がある場合はそれを返す
      else {
        return value;
      }
    }
  }

  // --------------------------------------------------------------------------
  // getter
  // --------------------------------------------------------------------------

  /// 現在、値が保持されている SrcK の集合を取得する
  Set<SrcK> get activeKeys => source.keys.toSet();

  // --------------------------------------------------------------------------
  // 複製メソッド
  // --------------------------------------------------------------------------

  /// 自身の一部を更新して、複製した [AlterKeyLazyMap] の新しい枠を返す
  AlterKeyLazyMap<SrcK, RefK, V> copyWith(SrcK key, V value) {
    final newMap = Map<SrcK, V>.of(source)
      ..[key] = value;

    return AlterKeyLazyMap(
      onReference: onReference,
      initialData: newMap,
      onAnyAccess: onAnyAccess,
      onNewAccess: onNewAccess,
      placeholder: placeholder,
    );
  }

  /// 自身を複製して、新しい Map を持つ [AlterKeyLazyMap] を返す
  AlterKeyLazyMap<SrcK, RefK, V> copyAs(Map<SrcK, V> newMap) =>
      AlterKeyLazyMap(
        onReference: onReference,
        initialData: newMap,
        onAnyAccess: onAnyAccess,
        onNewAccess: onNewAccess,
        placeholder: placeholder,
      );
}