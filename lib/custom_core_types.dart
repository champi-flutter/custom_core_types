library custom_core_types;

// custom_core_types
// constrained_data_type
export 'package:custom_core_types/src/custom_core_types/constrained_data_type/constrained_int/allowed_int.dart';
export 'package:custom_core_types/src/custom_core_types/constrained_data_type/constrained_int/ranged_int.dart';
// called_type_wrapper
export 'package:custom_core_types/src/custom_core_types/called_type_wrapper/result.dart';
export 'package:custom_core_types/src/custom_core_types/called_type_wrapper/subnullable.dart';
export 'package:custom_core_types/src/custom_core_types/called_type_wrapper/copyable_entity.dart';

// 2026/06/30 追加
export 'package:custom_core_types/src/custom_core_types/non_specified.dart';
// 2026/06/08 追加: /custom_date_type
export 'package:custom_core_types/src/custom_core_types/custom_date_type/date.dart';

export 'package:custom_core_types/src/custom_core_types/custom_date_type/month.dart';

export 'package:custom_core_types/src/custom_core_types/custom_date_type/unique_week.dart';

// /custom_stream
export 'package:custom_core_types/src/custom_core_types/custom_stream/identifiable_stream_subscription.dart';
export 'package:custom_core_types/src/custom_core_types/custom_stream/stream_handler/single_stream_handler/interface/single_stream_handler_interface.dart';
export 'package:custom_core_types/src/custom_core_types/custom_stream/stream_handler/single_stream_handler/implementation/single_stream_handler_base_implementation.dart';
export 'package:custom_core_types/src/custom_core_types/custom_stream/stream_handler/single_stream_handler/implementation/single_stream_handler_implementation_with_initial_loading.dart';

// 2026/08/13 追加: /cache_handler
export 'package:custom_core_types/src/custom_core_types/cache_handler/value_type/value_map.dart';

export 'package:custom_core_types/src/custom_core_types/cache_handler/interface/cache_handler_base_interface.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/interface/list_cache_handler_base_interface.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/interface/floating_list_cache_handler_base_interface.dart';

export 'package:custom_core_types/src/custom_core_types/cache_handler/base_cache/base_cache.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/base_cache/base_cache_entry.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/base_cache/base_cache_handler.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/simple_cache/simple_cache.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/simple_cache/simple_cache_entry.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/simple_cache/simple_cache_handler.dart';
// evicting_cache
export 'package:custom_core_types/src/custom_core_types/cache_handler/evicting_cache/evicting_cache.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/evicting_cache/lfu/lfu_cache.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/evicting_cache/lfu/lfu_cache_entry.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/evicting_cache/lfu/lfu_cache_handler.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/evicting_cache/fifo/fifo_cache.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/evicting_cache/fifo/fifo_cache_entry.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/evicting_cache/fifo/fifo_cache_handler.dart';
// expirable_cache
export 'package:custom_core_types/src/custom_core_types/cache_handler/expirable_cache/expirable_cache.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/expirable_cache/ttl/ttl_cache.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/expirable_cache/ttl/ttl_cache_entry.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/expirable_cache/ttl/ttl_cache_handler.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/expirable_cache/ttl/expiration_timer.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/expirable_cache/sliding_ttl/sliding_ttl_cache.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/expirable_cache/sliding_ttl/sliding_ttl_cache_entry.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/expirable_cache/sliding_ttl/sliding_ttl_cache_handler.dart';
// list_cache
export 'package:custom_core_types/src/custom_core_types/cache_handler/list_cache_handler/base_list_cache/base_list_cache.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/list_cache_handler/base_list_cache/base_list_cache_entry.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/list_cache_handler/base_list_cache/base_list_cache_handler.dart';
// evicting_list_cache
export 'package:custom_core_types/src/custom_core_types/cache_handler/list_cache_handler/evicting_list_cache/evicting_list_cache.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/list_cache_handler/evicting_list_cache/lfu/lfu_list_cache.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/list_cache_handler/evicting_list_cache/lfu/lfu_list_cache_entry.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/list_cache_handler/evicting_list_cache/lfu/lfu_list_cache_handler.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/list_cache_handler/evicting_list_cache/fifo/fifo_list_cache.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/list_cache_handler/evicting_list_cache/fifo/fifo_list_cache_entry.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/list_cache_handler/evicting_list_cache/fifo/fifo_list_cache_handler.dart';
// floating_list_cache
export 'package:custom_core_types/src/custom_core_types/cache_handler/list_cache_handler/floating_list_cache/base_floating_list_cache/base_floating_list_cache.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/list_cache_handler/floating_list_cache/base_floating_list_cache/base_floating_list_cache_handler.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/list_cache_handler/floating_list_cache/evicting_floating_list_cache/evicting_floating_list_cache.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/list_cache_handler/floating_list_cache/evicting_floating_list_cache/lfu/lfu_floating_list_cache.dart';
export 'package:custom_core_types/src/custom_core_types/cache_handler/list_cache_handler/floating_list_cache/evicting_floating_list_cache/lfu/lfu_floating_list_cache_handler.dart';


// 2026/08/19 追加: /custom_collection
export 'package:custom_core_types/src/custom_core_types/custom_collection/identified_map.dart';
export 'package:custom_core_types/src/custom_core_types/custom_collection/alter_key_map.dart';
export 'package:custom_core_types/src/custom_core_types/custom_collection/bi_map.dart';
export 'package:custom_core_types/src/custom_core_types/custom_collection/fixed_list.dart';
export 'package:custom_core_types/src/custom_core_types/custom_collection/group.dart';
export 'package:custom_core_types/src/custom_core_types/custom_collection/lazy_map.dart';
export 'package:custom_core_types/src/custom_core_types/custom_collection/collection_snapshot/list_snapshot.dart';
export 'package:custom_core_types/src/custom_core_types/custom_collection/collection_snapshot/map_snapshot.dart';

// extended_core
export 'package:custom_core_types/src/extended_core/date_time_options.dart';
// 2026/06/30 追加
export 'package:custom_core_types/src/extended_core/map_options.dart';
// 2026/12/21 追加
export 'package:custom_core_types/src/extended_core/iterable_options.dart';


// calculator
// comparator
export 'package:custom_core_types/src/calculator/comparator/int_value_comparator.dart';
