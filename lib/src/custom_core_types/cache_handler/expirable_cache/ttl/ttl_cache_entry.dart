


import 'package:custom_core_types/src/custom_core_types/cache_handler/base_cache/base_cache_entry.dart';
import 'package:custom_core_types/src/custom_core_types/cache_handler/expirable_cache/ttl/expiration_timer.dart';

/// TTL キャッシュのエントリ
class TtlCacheEntry<V> extends BaseCacheEntry<V> {
  TtlCacheEntry(super.value);

  @override
  bool onAccess() => true;

  ExpirationTimer? expirationTimer;
}
