



import 'package:custom_core_types/src/custom_core_types/cache_handler/expirable_cache/ttl/ttl_cache_entry.dart';

/// スライド式 TTL キャッシュのエントリ
class SlidingTtlCacheEntry<V> extends TtlCacheEntry<V> {
  SlidingTtlCacheEntry(super.value);

  /// アクセスされると、有効期限タイマーが最初からになる
  @override
  bool onAccess() {
    expirationTimer?.slide();
    return true;
  }
}