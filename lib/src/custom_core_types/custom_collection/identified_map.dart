typedef IdentifiedInputEntry<I, V> = ({I id, V value});

class IdentifiedEntry<I, V> {
  final I id;
  final V value;

  const IdentifiedEntry(this.id, this.value);
}

abstract class IdentifiedMap<I, V> {
  final Map<I, IdentifiedEntry<I, V>> _source;

  IdentifiedMap.init({IdentifiedInputEntry<I, V>? firstEntry})
    : _source = firstEntry == null
          ? <I, IdentifiedEntry<I, V>>{}
          : {
              firstEntry.id: IdentifiedEntry<I, V>(
                firstEntry.id,
                firstEntry.value,
              ),
            };

  IdentifiedMap.fromMap(Map<I, V> map, {V Function(V value)? onDeepCopy})
    : _source = {
        for (final entry in map.entries)
          entry.key: IdentifiedEntry<I, V>(
            entry.key,
            onDeepCopy == null ? entry.value : onDeepCopy(entry.value),
          ),
      };

  IdentifiedMap.of(IdentifiedMap<I, V> other, {V Function(V value)? onDeepCopy})
    : _source = onDeepCopy == null
          ? Map<I, IdentifiedEntry<I, V>>.of(other._source)
          : {
              for (final entry in other._source.entries)
                entry.key: IdentifiedEntry<I, V>(
                  entry.key,
                  onDeepCopy(entry.value.value),
                ),
            };

  IdentifiedMap.unmodifiable(IdentifiedMap<I, V> other)
    : _source = Map<I, IdentifiedEntry<I, V>>.unmodifiable(other._source);

  IdentifiedMap.fromEntries(Iterable<IdentifiedEntry<I, V>> entries)
    : _source = {for (final entry in entries) entry.id: entry};

  IdentifiedMap.fromEntryRecord(Iterable<IdentifiedInputEntry<I, V>> entries)
    : _source = {
        for (final entry in entries)
          entry.id: IdentifiedEntry<I, V>(entry.id, entry.value),
      };

  IdentifiedMap._fromSource(Map<I, IdentifiedEntry<I, V>> source)
    : _source = Map.of(source);

  Map<I, V> toMap() => {
    for (final entry in _source.entries) entry.key: entry.value.value,
  };

  V? operator [](I id) => _source[id]?.value;

  void operator []=(I id, V value) {
    _source[id] = IdentifiedEntry<I, V>(id, value);
  }

  /// 引数の変換関数に従って Map を返す
  Map<I2, V2> map<I2, V2>(MapEntry<I2, V2> Function(I id, V value) convert) =>
      _source.map<I2, V2>((id, entry) => convert(id, entry.value));

  // getter

  /// エントリを取得する
  Iterable<IdentifiedEntry<I, V>> get entries => _source.values;

  /// ID の一覧を取得する
  Iterable<I> get ids => _source.keys;

  /// 値の一覧を取得する
  Iterable<V> get values => _source.values.map((entry) => entry.value);

  bool get isEmpty => _source.isEmpty;

  bool get isNotEmpty => _source.isNotEmpty;

  int get length => _source.length;

  // 内部変更メソッド

  void clear() => _source.clear();

  /// ID と Value の組み合わせを追加する
  void add(IdentifiedInputEntry<I, V> entry) {
    _source[entry.id] = IdentifiedEntry(entry.id, entry.value);
  }

  /// ID と Value の組み合わせを追加する
  void addMap(Map<I, V> map) {
    for (final entry in map.entries) {
      _source[entry.key] = IdentifiedEntry<I, V>(entry.key, entry.value);
    }
  }

  /// ID と Value の組み合わせを、 `Iterable<IdentifiedEntry<I, V>>` で追加する
  void addEntries(Iterable<IdentifiedEntry<I, V>> newEntries) {
    _source.addEntries(
      newEntries.map(
        (entry) => MapEntry<I, IdentifiedEntry<I, V>>(entry.id, entry),
      ),
    );
  }

  /// 指定 ID の value に対する更新処理を与える
  ///
  ///  - [ifAbsent]: 指定 ID が存在しない場合の処理
  void update(I id, V Function(V value) update, {V Function()? ifAbsent}) {
    _source.update(
      id,
      (entry) => IdentifiedEntry<I, V>(id, update(entry.value)),
      ifAbsent: ifAbsent == null
          ? null
          : () => IdentifiedEntry<I, V>(id, ifAbsent()),
    );
  }

  /// すべてのエントリに対する更新処理を与える
  void updateAll(V Function(I id, V value) update) {
    _source.updateAll(
      (id, entry) => IdentifiedEntry<I, V>(id, update(id, entry.value)),
    );
  }

  /// 指定 ID のエントリを削除する
  V? removeAt(I id) {
    return _source.remove(id)?.value;
  }

  /// 引数の関数が true を返すエントリを削除する
  void removeWhere(bool Function(I id, V value) test) {
    _source.removeWhere((id, entry) => test(id, entry.value));
  }
}

// abstract class IdentifiedMap<I, V> {
//   final Map<I, V> _source;
//
//   IdentifiedMap.init(MapEntry<I, V> firstEntry)
//       : _source = {firstEntry.key: firstEntry.value};
//
//   IdentifiedMap.fromMap(Map<I, V> source, {V Function(V)? onDeepCopy})
//       : _source = onDeepCopy == null
//       ? Map.of(source)
//       : {
//     for (final entry in source.entries)
//       entry.key: onDeepCopy(entry.value),
//   };
//
//   IdentifiedMap.of(IdentifiedMap<I, V> other, {V Function(V)? onDeepCopy})
//       : _source = onDeepCopy == null
//       ? Map.of(other._source)
//       : {
//     for (final entry in other._source.entries)
//       entry.key: onDeepCopy(entry.value),
//   };
//
//   IdentifiedMap.unmodifiable(IdentifiedMap<I, V> other)
//       : _source = Map.unmodifiable(other._source);
//
//   IdentifiedMap.fromEntries(Iterable<MapEntry<I, V>> entries)
//       : _source = Map.fromEntries(entries);
//
//   Map<I, V> toMap() => Map.of(_source);
//
//   V? operator [](I id) {
//     return _source[id];
//   }
//
//   void operator []=(I id, V value) {
//     _source[id] = value;
//   }
//
//   void clear() => _source.clear();
//
//   Map<I2, V2> map<I2, V2>(MapEntry<I2, V2> Function(I id, V value) convert) =>
//       _source.map(convert);
//
//   Iterable<MapEntry<I, V>> get entries => _source.entries;
//
//   Iterable<I> get ids => _source.keys;
//
//   Iterable<V> get values => _source.values;
//
//   bool get isEmpty => _source.isEmpty;
//
//   bool get isNotEmpty => _source.isNotEmpty;
//
//   int get length => _source.length;
//
//   // 変更メソッド
//   void addMap(Map<I, V> map) => _source.addAll(map);
//
//   void addEntries(Iterable<MapEntry<I, V>> newEntries) =>
//       _source.addEntries(newEntries);
//
//   /// 指定 [id] （第1引数）の value に対する更新処理（第二引数）を与える
//   ///
//   ///  - [ifAbsent]: 指定 [id] が存在しない場合の処理
//   void update(I id, V Function(V value) update, {V Function()? ifAbsent}) =>
//       _source.update(id, update, ifAbsent: ifAbsent);
//
//   /// すべてのエントリに対する更新処理を与える
//   void updateAll(V Function(I id, V value) update) => _source.updateAll(update);
//
//   /// 指定 [id] のエントリを削除する
//   V? removeAt(I id) => _source.remove(id);
//
//   /// 引数の関数が `true` を返すエントリを削除する
//   void removeWhere(bool Function(I id, V value) test) =>
//       _source.removeWhere(test);
// }
