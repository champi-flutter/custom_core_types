

extension IntValueComparator on int{
  /// 引数の Set の数値のうちのどれかに一致するかどうか
  bool matchesAny(Set<int> allowed) => allowed.contains(this);
}