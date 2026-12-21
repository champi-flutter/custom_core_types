
extension IterableOptions<E> on Iterable<E>{
  /// 対象の実体が `List` ならそのまま返し、それ以外なら、[toList] を返す
  List<E> asList({required bool growable}){
    final Iterable<E> iterable = this;
    return iterable is List<E>
        ? iterable
        : iterable.toList(growable: growable);
  }
}