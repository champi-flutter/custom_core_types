import 'package:flutter/foundation.dart';

/// `Map` のその時点での状態を格納するクラス
abstract class _MapSnapshotBase<K, V> {
  _MapSnapshotBase(Map<K, V> data, V Function(V) copyBuilder)
    : _data = Map<K, V>.unmodifiable(data),
      _copyBuilder = copyBuilder;

  final Map<K, V> _data;

  /// 新しいオブジェクトを生成する関数
  final V Function(V) _copyBuilder;

  // Iterable<K> get keys => _data.keys;
  //
  // Iterable<V> get values => _data.values;
  //
  // Iterable<MapEntry<K, V>> get entries => _data.entries;

  int get length => _data.length;

  bool get isEmpty => _data.isEmpty;

  bool get isNotEmpty => _data.isNotEmpty;

  bool containsKey(Object? key) => _data.containsKey(key);

  bool containsValue(Object? value) => _data.containsValue(value);

  V? operator [](Object? key) => _data[key];

  Map<K, V> toMutable() =>
      _data.map((K key, V object) => MapEntry<K, V>(key, _copyBuilder(object)));
}

// Map<K, V> toMutable() => Map<K, V>.of(_data);

abstract class _DataMapSnapshot<K, V> extends _MapSnapshotBase<K, V> {
  _DataMapSnapshot(Map<K, V> data) : super(data, (V v) => v);
}

/// `Map<K, O>` のその時点での状態を格納するクラス
abstract class ObjectMapSnapshot<K, O> extends _MapSnapshotBase<K, O> {
  /// `Map<K, O>` のその時点での状態を格納するクラス
  ///
  /// 以下のように、[copyBuilder] を継承先で実装すること。
  /// ```
  /// class User {
  ///   String? name;
  ///
  ///   User(this.name);
  /// }
  ///
  /// class UserMapSnapshot extends ObjectMapSnapshot<int, User> {
  ///   UserMapSnapshot(Map<int, User> data) : super(data, (user) => User(user.name));
  /// }
  /// ```
  ObjectMapSnapshot(super.data, super.copyBuilder);

  @override
  Map<K, O> toMutable() =>
      _data.map((K key, O object) => MapEntry<K, O>(key, _copyBuilder(object)));
}

/// `Map<K, int>` のその時点での状態を格納するクラス
abstract class IntMapSnapshot<K> extends _DataMapSnapshot<K, int> {
  IntMapSnapshot(super.data);
}

/// `Map<K, double>` のその時点での状態を格納するクラス
abstract class DoubleMapSnapshot<K> extends _DataMapSnapshot<K, double> {
  DoubleMapSnapshot(super.data);
}

/// `Map<K, String>` のその時点での状態を格納するクラス
abstract class StringMapSnapshot<K> extends _DataMapSnapshot<K, String> {
  StringMapSnapshot(super.data);
}

/// `Map<K, bool>` のその時点での状態を格納するクラス
abstract class BoolMapSnapshot<K> extends _DataMapSnapshot<K, bool> {
  BoolMapSnapshot(super.data);
}

/// snapshot-gen によってスナップショットクラスを設置しているオブジェクトクラス専用の
/// MapSnapshot
///
/// 【ジェネリクス】
///  - [K] （1つ目）: Map の key
///  - [O] （2つ目）: Map の value に当てはめるオブジェクトクラス
///  - [S] （3つ目）: オブジェクトクラスに対応するスナップショットクラス
///  （snapshot-gen で生成）
///
/// 内部で、 [_data] をスナップショットクラスで保有し、 [unfreeze] でオブジェクトクラス
/// の状態で返す。
///
/// 【使用例】
/// ```
/// class Hoge {
///   double value; // 可変
///
///   Hoge(this.value);
///
///   /// 新しいインスタンスをスナップショットとして渡す
///   HogeSnapshot pass() => HogeSnapshot._(Hoge(value));
/// }
///
/// // snapshot-gen で生成する
/// class HogeSnapshot {
///   final Hoge data;
///
///   const HogeSnapshot._(this.data);
/// }
///
/// class HogeMapSnapshot extends SnapshotMapSnapshot<int, Hoge, HogeSnapshot> {
///   HogeMapSnapshot(super.hogeMap)
///       : super(
///     onPass: (Hoge hoge) => hoge.pass(),
///     onData: (HogeSnapshot snapshot) => snapshot.data,
///   );
/// }
/// ```
abstract class SnapshotMapSnapshot<K, O, S> extends _MapSnapshotBase<K, S> {
  SnapshotMapSnapshot(
    Map<K, O> data, {
    required S Function(O) onPass,
    required this.onData,
  }) : super(
         // pass したスナップショットを他で流用するのを防ぐため、内部で pass を行う
         // （スナップショットクラスの data はスナップショットインスタンス 1 つに対して
         //  1 つなので、data を呼び出す = スナップショットでなくなる）
         data.map((K key, O object) => MapEntry(key, onPass(object))),
         (S snapshot) => snapshot,
       );

  /// スナップショットから元のオブジェクトに戻す関数
  ///
  /// ```
  /// HogeMapSnapshot(super.hogeMap)
  ///     : super(
  ///   onPass: (Hoge hoge) => hoge.pass(),
  ///   onData: (HogeSnapshot snapshot) => snapshot.data,
  /// );
  /// ```
  @protected
  final O Function(S) onData;

  /// スナップショットからオブジェクトの Map の状態に戻す
  Map<K, O> unfreeze() => _data.map(
    (K key, S snapshot) => MapEntry<K, O>(key, onData(snapshot)),
  );

  @Deprecated("この MapSnapshot では toMutable は使用できません。")
  @protected
  @override
  Map<K, S> toMutable() => throw UnsupportedError("");
}


